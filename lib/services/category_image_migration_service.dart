import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:tree_blazz_01/data/models/categories_model.dart';

/// Service to migrate category images to Firebase Storage and update Firestore
class CategoryImageMigrationService extends GetxController {
  static CategoryImageMigrationService get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Observable variables for UI feedback
  final isProcessing = false.obs;
  final progressMessage = ''.obs;
  final migrationProgress = 0.0.obs;

  /// Fetch all categories with their current image paths
  Future<List<CategoryModel>> fetchAllCategories() async {
    try {
      progressMessage.value = 'Fetching categories from Firestore...';
      final result = await _db.collection("Categories").get();
      final categories =
          result.docs.map((e) => CategoryModel.fromSnapshot(e)).toList();

      debugPrint('Found ${categories.length} categories');
      for (var category in categories) {
        debugPrint(
            'Category: ${category.name}, Current Image Path: ${category.image}');
      }

      return categories;
    } catch (e) {
      progressMessage.value = 'Error fetching categories: $e';
      debugPrint('Error fetching categories: $e');
      rethrow;
    }
  }

  /// Download image from URL and return bytes
  Future<Uint8List?> downloadImageFromUrl(String imageUrl) async {
    try {
      if (imageUrl.isEmpty) return null;

      debugPrint('Downloading image from: $imageUrl');
      final response = await http.get(Uri.parse(imageUrl)).timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw Exception('Download timeout for $imageUrl'),
      );

      if (response.statusCode == 200) {
        debugPrint('Successfully downloaded image: $imageUrl');
        return response.bodyBytes;
      } else {
        debugPrint('Failed to download image. Status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Error downloading image: $e');
      return null;
    }
  }

  /// Upload image bytes to Firebase Storage
  Future<String?> uploadImageToStorage(
      String imageName, Uint8List imageBytes) async {
    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${timestamp}_$imageName';
      final ref = _storage.ref('categories').child(fileName);

      await ref.putData(imageBytes);
      final downloadUrl = await ref.getDownloadURL();

      debugPrint('Image uploaded successfully: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      debugPrint('Error uploading image to storage: $e');
      return null;
    }
  }

  /// Update category document with new image URL
  Future<bool> updateCategoryImageUrl(
      String categoryId, String newImageUrl) async {
    try {
      await _db.collection("Categories").doc(categoryId).update({
        'image': newImageUrl,
        'migrated': true,
        'migratedAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Category $categoryId updated with new image URL');
      return true;
    } catch (e) {
      debugPrint('Error updating category: $e');
      return false;
    }
  }

  /// Main migration function - Migrate all category images
  Future<Map<String, dynamic>> migrateAllCategoryImages() async {
    try {
      isProcessing.value = true;
      progressMessage.value = 'Starting category image migration...';
      migrationProgress.value = 0.0;

      // Fetch all categories
      final categories = await fetchAllCategories();

      if (categories.isEmpty) {
        progressMessage.value = 'No categories found to migrate';
        return {
          'success': false,
          'message': 'No categories found',
          'migratedCount': 0,
          'failedCount': 0,
        };
      }

      int successCount = 0;
      int failedCount = 0;
      final List<Map<String, dynamic>> migrationDetails = [];

      for (int i = 0; i < categories.length; i++) {
        final category = categories[i];

        if (category.image.isEmpty) {
          progressMessage.value =
              'Skipping ${category.name} - No image available';
          debugPrint('Skipping ${category.name} - No image');
          migrationDetails.add({
            'categoryId': category.id,
            'categoryName': category.name,
            'status': 'skipped',
            'reason': 'No image available',
          });
          continue;
        }

        progressMessage.value =
            'Processing ${category.name} (${i + 1}/${categories.length})...';
        migrationProgress.value = (i + 1) / categories.length;

        try {
          // Extract filename from image path
          final fileName = category.image.split('/').last.split('?').first;

          // Download image from current location
          final imageBytes = await downloadImageFromUrl(category.image);

          if (imageBytes == null || imageBytes.isEmpty) {
            progressMessage.value = 'Failed to download image for ${category.name}';
            failedCount++;
            migrationDetails.add({
              'categoryId': category.id,
              'categoryName': category.name,
              'status': 'failed',
              'reason': 'Failed to download image',
              'originalUrl': category.image,
            });
            continue;
          }

          // Upload to Firebase Storage
          final newUrl = await uploadImageToStorage(fileName, imageBytes);

          if (newUrl == null || newUrl.isEmpty) {
            progressMessage.value =
                'Failed to upload image to storage for ${category.name}';
            failedCount++;
            migrationDetails.add({
              'categoryId': category.id,
              'categoryName': category.name,
              'status': 'failed',
              'reason': 'Failed to upload to Firebase Storage',
              'originalUrl': category.image,
            });
            continue;
          }

          // Update Firestore with new URL
          final updateSuccess =
              await updateCategoryImageUrl(category.id, newUrl);

          if (updateSuccess) {
            successCount++;
            progressMessage.value = '✓ Successfully migrated ${category.name}';
            migrationDetails.add({
              'categoryId': category.id,
              'categoryName': category.name,
              'status': 'success',
              'originalUrl': category.image,
              'newUrl': newUrl,
            });
          } else {
            failedCount++;
            progressMessage.value =
                '✗ Failed to update ${category.name} in Firestore';
            migrationDetails.add({
              'categoryId': category.id,
              'categoryName': category.name,
              'status': 'failed',
              'reason': 'Failed to update Firestore',
              'newUrl': newUrl,
            });
          }
        } catch (e) {
          failedCount++;
          progressMessage.value = 'Error processing ${category.name}: $e';
          migrationDetails.add({
            'categoryId': category.id,
            'categoryName': category.name,
            'status': 'failed',
            'reason': e.toString(),
          });
        }
      }

      progressMessage.value =
          'Migration complete! Success: $successCount, Failed: $failedCount';
      migrationProgress.value = 1.0;

      return {
        'success': failedCount == 0,
        'message': 'Migration completed',
        'migratedCount': successCount,
        'failedCount': failedCount,
        'total': categories.length,
        'details': migrationDetails,
      };
    } catch (e) {
      isProcessing.value = false;
      progressMessage.value = 'Error during migration: $e';
      debugPrint('Migration error: $e');
      rethrow;
    } finally {
      isProcessing.value = false;
    }
  }

  /// Check current state of categories before migration
  Future<Map<String, dynamic>> checkCategoriesState() async {
    try {
      progressMessage.value = 'Checking categories state...';
      final categories = await fetchAllCategories();

      final categoriesWithImages =
          categories.where((c) => c.image.isNotEmpty).toList();
      final categoriesWithoutImages =
          categories.where((c) => c.image.isEmpty).toList();
      final alreadyMigrated =
          categories.where((c) => c.image.contains('firebasestorage')).toList();

      return {
        'totalCategories': categories.length,
        'categoriesWithImages': categoriesWithImages.length,
        'categoriesWithoutImages': categoriesWithoutImages.length,
        'alreadyMigrated': alreadyMigrated.length,
        'needsMigration': categoriesWithImages.length - alreadyMigrated.length,
        'categories': categories
            .map((c) => {
                  'id': c.id,
                  'name': c.name,
                  'currentImage': c.image,
                  'isFirebaseStorageUrl': c.image.contains('firebasestorage'),
                })
            .toList(),
      };
    } catch (e) {
      debugPrint('Error checking categories state: $e');
      rethrow;
    }
  }
}


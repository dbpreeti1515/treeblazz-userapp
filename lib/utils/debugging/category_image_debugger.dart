import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/categories/repositories/categories_repositories.dart';
import 'package:tree_blazz_01/services/category_image_migration_service.dart';

/// Debug utility for checking and migrating category images
/// Call this from main() or a debug screen to execute
class CategoryImageDebugger {
  /// Check the current state of category images
  static Future<void> checkCategoryImageStatus() async {
    try {
      debugPrint('\n========== CHECKING CATEGORY IMAGE STATUS ==========\n');

      final categoryRepo = CategoryRepository.instance;
      final status = await categoryRepo.checkImageMigrationStatus();

      debugPrint('Total Categories: ${status['totalCategories']}');
      debugPrint('Categories with Images: ${status['categoriesWithImages']}');
      debugPrint('Categories without Images: ${status['categoriesWithoutImages']}');
      debugPrint('Already Migrated to Firebase Storage: ${status['alreadyMigrated']}');
      debugPrint('Need Migration: ${status['needsMigration']}');

      debugPrint('\n--- Category Details ---\n');
      final categories = status['categories'] as List<dynamic>;
      for (var cat in categories) {
        debugPrint('ID: ${cat['id']}');
        debugPrint('Name: ${cat['name']}');
        debugPrint('Current Image URL: ${cat['currentImage']}');
        debugPrint('Is Firebase Storage URL: ${cat['isFirebaseStorageUrl']}');
        debugPrint('---');
      }

      debugPrint('\n========== STATUS CHECK COMPLETE ==========\n');
    } catch (e) {
      debugPrint('Error checking category image status: $e');
    }
  }

  /// Fetch all category images info (simpler method)
  static Future<void> fetchCategoryImageInfo() async {
    try {
      debugPrint('\n========== FETCHING CATEGORY IMAGE INFO ==========\n');

      final categoryRepo = CategoryRepository.instance;
      final imageInfo = await categoryRepo.getCategoriesImageInfo();

      debugPrint('Total Categories: ${imageInfo.length}');
      debugPrint('\n--- Details ---\n');

      for (var info in imageInfo) {
        debugPrint('✓ Category: ${info['name']}');
        debugPrint('  - ID: ${info['id']}');
        debugPrint('  - Current Image: ${info['currentImage']}');
        debugPrint('  - Has Image: ${info['hasImage']}');
        debugPrint('  - Is Firebase Storage: ${info['isFirebaseStorageUrl']}');
        debugPrint('');
      }

      debugPrint('========== FETCH COMPLETE ==========\n');
    } catch (e) {
      debugPrint('Error fetching category image info: $e');
    }
  }

  /// Start the image migration process
  static Future<void> startImageMigration() async {
    try {
      debugPrint('\n========== STARTING IMAGE MIGRATION ==========\n');

      final categoryRepo = CategoryRepository.instance;
      final result = await categoryRepo.migrateImagesToFirebaseStorage();

      debugPrint('\n--- MIGRATION RESULT ---\n');
      debugPrint('Success: ${result['success']}');
      debugPrint('Message: ${result['message']}');
      debugPrint('Migrated Count: ${result['migratedCount']}');
      debugPrint('Failed Count: ${result['failedCount']}');
      debugPrint('Total: ${result['total']}');

      if (result['details'] != null) {
        debugPrint('\n--- MIGRATION DETAILS ---\n');
        final details = result['details'] as List<dynamic>;
        for (var detail in details) {
          debugPrint('Category: ${detail['categoryName']}');
          debugPrint('Status: ${detail['status']}');
          if (detail['originalUrl'] != null) {
            debugPrint('Original: ${detail['originalUrl']}');
          }
          if (detail['newUrl'] != null) {
            debugPrint('New: ${detail['newUrl']}');
          }
          if (detail['reason'] != null) {
            debugPrint('Reason: ${detail['reason']}');
          }
          debugPrint('---');
        }
      }

      debugPrint('\n========== MIGRATION COMPLETE ==========\n');
    } catch (e) {
      debugPrint('Error during image migration: $e');
    }
  }

  /// Watch migration progress in real-time
  static void watchMigrationProgress() {
    try {
      final migrationService = Get.put(CategoryImageMigrationService());

      debugPrint('\n========== WATCHING MIGRATION PROGRESS ==========\n');

      // Listen to progress message changes
      ever(migrationService.progressMessage, (String message) {
        debugPrint('Progress: $message');
      });

      // Listen to progress value changes
      ever(migrationService.migrationProgress, (double progress) {
        final percentage = (progress * 100).toStringAsFixed(2);
        debugPrint('Progress: $percentage%');
      });

      // Listen to processing status
      ever(migrationService.isProcessing, (bool isProcessing) {
        debugPrint('Processing: $isProcessing');
      });

      debugPrint('Watchers activated. Migration updates will be logged.\n');
    } catch (e) {
      debugPrint('Error setting up progress watchers: $e');
    }
  }
}


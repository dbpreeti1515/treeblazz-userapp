import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/services/category_image_migration_service.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => CategoryRepository();

  // Variables
  final _db = FirebaseFirestore.instance;

  // Fetch Categories
  Future<List<CategoryModel>> fetchCategories() async {
    try {
      final result = await _db.collection("Categories").get();
      return result.docs.map((e) => CategoryModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }

  /// Get categories with their current image information
  Future<List<Map<String, dynamic>>> getCategoriesImageInfo() async {
    try {
      final result = await _db.collection("Categories").get();
      final categories =
          result.docs.map((e) => CategoryModel.fromSnapshot(e)).toList();

      return categories
          .map((category) => {
                'id': category.id,
                'name': category.name,
                'currentImage': category.image,
                'hasImage': category.image.isNotEmpty,
                'isFirebaseStorageUrl': category.image.contains('firebasestorage'),
                'description': category.description,
              })
          .toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }

  /// Start the image migration process
  Future<Map<String, dynamic>> migrateImagesToFirebaseStorage() async {
    try {
      final migrationService = Get.put(CategoryImageMigrationService());
      return await migrationService.migrateAllCategoryImages();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } catch (e) {
      throw 'Migration failed: $e';
    }
  }

  /// Check the current state of category images
  Future<Map<String, dynamic>> checkImageMigrationStatus() async {
    try {
      final migrationService = Get.put(CategoryImageMigrationService());
      return await migrationService.checkCategoriesState();
    } catch (e) {
      throw 'Error checking migration status: $e';
    }
  }
}

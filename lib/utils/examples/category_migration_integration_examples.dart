/// Example Integration File
/// This file demonstrates how to integrate the category image migration
/// into your application at different points.

// ============================================================================
// EXAMPLE 1: Add to a Settings/Admin Screen
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/categories/repositories/categories_repositories.dart';
import 'package:tree_blazz_01/features/shop/categories/view/screen/category_image_migration_screen.dart';

import '../../data/models/categories_model.dart';
import '../../services/category_image_migration_service.dart';
import '../debugging/category_image_debugger.dart';

class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Settings')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Category Image Migration'),
            subtitle: const Text('Migrate images to Firebase Storage'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.to(
              () => const CategoryImageMigrationScreen(),
            ),
          ),
          // ... other settings
        ],
      ),
    );
  }
}



class AppInitializer {
  static Future<void> initializeApp() async {
    // ... other initialization code

    // Check if categories need migration
    final categoryRepo = CategoryRepository.instance;
    final status = await categoryRepo.checkImageMigrationStatus();

    if (status['needsMigration'] > 0) {
      // Show notification or prompt to admin
      print('WARNING: ${status['needsMigration']} categories need image migration');
    }
  }
}



class BackgroundMigrationService {
  static Future<void> startAutomaticMigration() async {
    final migrationService = Get.put(CategoryImageMigrationService());

    // Watch for completion
    ever(migrationService.isProcessing, (bool isProcessing) {
      if (!isProcessing) {
        print('Migration completed in background');
      }
    });

    // Start migration without blocking UI
    migrationService.migrateAllCategoryImages();
  }
}


class CategoryStatusWidget extends StatefulWidget {
  const CategoryStatusWidget({super.key});

  @override
  State<CategoryStatusWidget> createState() => _CategoryStatusWidgetState();
}

class _CategoryStatusWidgetState extends State<CategoryStatusWidget> {
  Map<String, dynamic>? _statusData;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    final status = await CategoryImageDebugger.checkCategoryImageStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Category Images Status'),
            const SizedBox(height: 8),
            if (_statusData == null)
              const CircularProgressIndicator()
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Migrated: ${_statusData!['alreadyMigrated']}'),
                  Text('Pending: ${_statusData!['needsMigration']}'),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// EXAMPLE 5: Console Output Script (For Development)
// ============================================================================

/*
Add this to your main.dart for debugging during development:

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ... other initialization ...

  // Check category image status
  if (kDebugMode) {
    try {
      await CategoryImageDebugger.checkCategoryImageStatus();
    } catch (e) {
      debugPrint('Error checking categories: $e');
    }
  }

  runApp(const MyApp());
}
*/

// ============================================================================
// EXAMPLE 6: Category Controller Enhancement
// ============================================================================


class EnhancedCategoryController extends GetxController {
  final categories = <CategoryModel>[].obs;
  final migrationStatus = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    checkImageMigrationStatus();
  }

  Future<void> fetchCategories() async {
    // existing implementation
  }

  Future<void> checkImageMigrationStatus() async {
    try {
      final status =
          await CategoryRepository.instance.checkImageMigrationStatus();
      migrationStatus.value = status;

      if (status['needsMigration'] > 0) {
        // Show banner or notification to admin
        Get.snackbar(
          'Images Need Migration',
          '${status['needsMigration']} categories need image migration',
          duration: const Duration(seconds: 10),
        );
      }
    } catch (e) {
      // Handle error silently
    }
  }

  Future<void> migrateCategoryImages() async {
    try {
      final result =
          await CategoryRepository.instance.migrateImagesToFirebaseStorage();
      if (result['success']) {
        Get.snackbar('Success', 'All images migrated successfully');
        checkImageMigrationStatus();
      } else {
        Get.snackbar(
          'Partial Success',
          'Migrated: ${result['migratedCount']}, Failed: ${result['failedCount']}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Migration failed: $e');
    }
  }
}

// ============================================================================
// EXAMPLE 7: Firebase Firestore Listener (Real-time Monitoring)
// ============================================================================



class CategoryMigrationListener {
  static void startListening() {
    FirebaseFirestore.instance.collection('Categories').snapshots().listen(
      (snapshot) {
        int migratedCount = 0;
        int totalCount = snapshot.docs.length;

        for (var doc in snapshot.docs) {
          final data = doc.data();
          if (data['migrated'] == true) {
            migratedCount++;
          }
        }

        final percentage = (migratedCount / totalCount * 100).toStringAsFixed(2);
        print('Migration Progress: $migratedCount/$totalCount ($percentage%)');
      },
    );
  }
}

// ============================================================================
// EXAMPLE 8: Test in a Temporary Debug Screen
// ============================================================================

class DebugCategoryMigrationScreen extends StatelessWidget {
  const DebugCategoryMigrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debug: Category Migration')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: CategoryImageDebugger.checkCategoryImageStatus,
              child: const Text('Check Status'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: CategoryImageDebugger.fetchCategoryImageInfo,
              child: const Text('Fetch Image Info'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: CategoryImageDebugger.startImageMigration,
              child: const Text('Start Migration'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: CategoryImageDebugger.watchMigrationProgress,
              child: const Text('Watch Progress'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NOTES FOR INTEGRATION
// ============================================================================

/*
When integrating into your app:

1. RECOMMENDED: Start with the debug utility in main.dart
   - Check status before full release
   - Verify no errors occur

2. ADD TO ADMIN/SETTINGS PANEL
   - Use CategoryImageMigrationScreen for UI
   - Allows admins to trigger migration as needed

3. AUTOMATE IF DESIRED
   - Use BackgroundMigrationService example
   - Run silently in background on app startup

4. MONITOR IN PRODUCTION
   - Add CategoryMigrationListener to track progress
   - Show dashboard or notification when needed

5. SAFE TO RUN MULTIPLE TIMES
   - Service skips already-migrated images
   - Won't cause duplicate uploads
   - Can be scheduled periodically

6. ERROR HANDLING
   - Service logs all failures
   - Doesn't stop on individual errors
   - Returns detailed report

7. PERFORMANCE
   - Downloads 1 image at a time (sequential)
   - Doesn't block UI
   - Can handle hundreds of images

8. COSTS
   - Consider Firebase Storage pricing
   - Egress costs for downloads
   - Storage costs for uploads
   - Budget accordingly
*/


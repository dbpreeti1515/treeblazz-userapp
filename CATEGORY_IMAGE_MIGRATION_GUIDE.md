# Category Image Migration Guide

## Overview
This guide explains how to migrate all category images from their current locations to Firebase Storage and update the Firestore collection with the new URLs.

## Architecture

### Files Created

1. **`lib/services/category_image_migration_service.dart`**
   - Main service handling image migration
   - Fetches categories, downloads images, uploads to Firebase Storage, and updates Firestore
   - Provides real-time progress tracking via Observable variables
   - Methods:
     - `fetchAllCategories()` - Fetch all categories with their current image paths
     - `downloadImageFromUrl(String imageUrl)` - Download image bytes from URL
     - `uploadImageToStorage(String imageName, Uint8List imageBytes)` - Upload to Firebase Storage
     - `updateCategoryImageUrl(String categoryId, String newImageUrl)` - Update Firestore
     - `migrateAllCategoryImages()` - Execute full migration
     - `checkCategoriesState()` - Check current migration status

2. **`lib/features/shop/categories/repositories/categories_repositories.dart`** (Updated)
   - Added migration functions to CategoryRepository:
     - `getCategoriesImageInfo()` - Get all categories and their current image info
     - `migrateImagesToFirebaseStorage()` - Trigger migration process
     - `checkImageMigrationStatus()` - Check current status

3. **`lib/utils/debugging/category_image_debugger.dart`**
   - Debug utility for testing and monitoring
   - Methods:
     - `checkCategoryImageStatus()` - Display current status
     - `fetchCategoryImageInfo()` - Fetch and display category info
     - `startImageMigration()` - Execute migration with detailed logs
     - `watchMigrationProgress()` - Monitor real-time progress

## How to Use

### Step 1: Check Current Category Image Status

Add this to your app initialization or a debug screen:

```dart
import 'package:tree_blazz_01/utils/debugging/category_image_debugger.dart';

// In your app or a test screen
void debugCategoryImages() async {
  // Check status
  await CategoryImageDebugger.checkCategoryImageStatus();
  
  // Or simply fetch image info
  await CategoryImageDebugger.fetchCategoryImageInfo();
}
```

This will output something like:
```
========== FETCHING CATEGORY IMAGE INFO ==========

Total Categories: 5

--- Details ---

✓ Category: Electronics
  - ID: cat_001
  - Current Image: https://example.com/categories/electronics.jpg
  - Has Image: true
  - Is Firebase Storage: false

✓ Category: Fashion
  - ID: cat_002
  - Current Image: https://example.com/categories/fashion.jpg
  - Has Image: true
  - Is Firebase Storage: false

...
```

### Step 2: Execute the Migration

```dart
import 'package:tree_blazz_01/utils/debugging/category_image_debugger.dart';

void startMigration() async {
  // Watch progress in real-time (optional)
  CategoryImageDebugger.watchMigrationProgress();
  
  // Start migration
  await CategoryImageDebugger.startImageMigration();
}
```

This will:
1. Fetch all categories from Firestore
2. Download each image from its current location
3. Upload the image to Firebase Storage under `categories/` folder
4. Update the Firestore document with the new Firebase Storage URL
5. Mark the document as migrated

Output example:
```
========== STARTING IMAGE MIGRATION ==========

Processing Electronics (1/5)...
✓ Successfully migrated Electronics
Processing Fashion (2/5)...
✓ Successfully migrated Fashion
...

--- MIGRATION RESULT ---

Success: true
Message: Migration completed
Migrated Count: 5
Failed Count: 0
Total: 5

========== MIGRATION COMPLETE ==========
```

### Step 3: Verify Migration

After migration, verify that all images were successfully transferred:

```dart
void verifyCategoryImages() async {
  await CategoryImageDebugger.checkCategoryImageStatus();
}
```

Output should show:
```
Total Categories: 5
Categories with Images: 5
Categories without Images: 0
Already Migrated to Firebase Storage: 5
Need Migration: 0
```

## Features

### Real-Time Progress Tracking
The `CategoryImageMigrationService` provides Observable variables for UI integration:

```dart
class YourMigrationScreen extends GetView<CategoryImageMigrationService> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() => Text('Processing: ${controller.progressMessage.value}')),
        Obx(() => LinearProgressIndicator(
          value: controller.migrationProgress.value,
        )),
        Obx(() => controller.isProcessing.value 
          ? CircularProgressIndicator()
          : SizedBox.shrink()),
      ],
    );
  }
}
```

### Error Handling
The migration service gracefully handles:
- Network timeouts (30-second timeout per image)
- Missing or empty images (skipped)
- Download failures
- Upload failures
- Firestore update failures

Each failure is logged with a reason and included in the final report.

### Firestore Document Updates
When an image is successfully migrated, the document is updated with:
```json
{
  "image": "https://firebasestorage.googleapis.com/v0/.../new-image-url",
  "migrated": true,
  "migratedAt": Timestamp.now()
}
```

## Firebase Storage Path Structure

Images are stored in Firebase Storage at:
```
gs://your-bucket/categories/[timestamp]_[original-filename]
```

Example:
```
gs://your-bucket/categories/1714521600000_electronics.jpg
gs://your-bucket/categories/1714521605000_fashion.jpg
```

## Troubleshooting

### Issue: Images are not downloading
**Solution:** Check that the original image URLs are accessible and don't require authentication.

### Issue: Upload fails to Firebase Storage
**Solution:** Ensure your Firebase Storage rules allow writes:
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /categories/{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### Issue: Firestore update fails
**Solution:** Verify that your Firestore security rules allow updates to the Categories collection.

### Issue: Mixed results (some succeeded, some failed)
**Solution:** Review the migration details in the output to identify specific failures and retry if needed.

## Next Steps

1. **Test with a small set**: Start by migrating a few categories first
2. **Monitor storage**: Check Firebase Storage console to verify images are there
3. **Verify URLs**: Click on the image URLs in your app to confirm they work
4. **Set retention policies**: Plan to delete old image hosting after migration is verified
5. **Update security rules**: Adjust Firestore rules if needed for post-migration optimization

## API Reference

### CategoryImageMigrationService

```dart
// Observable variables for UI binding
final isProcessing = false.obs;
final progressMessage = ''.obs;
final migrationProgress = 0.0.obs;

// Methods
Future<List<CategoryModel>> fetchAllCategories()
Future<Uint8List?> downloadImageFromUrl(String imageUrl)
Future<String?> uploadImageToStorage(String imageName, Uint8List imageBytes)
Future<bool> updateCategoryImageUrl(String categoryId, String newImageUrl)
Future<Map<String, dynamic>> migrateAllCategoryImages()
Future<Map<String, dynamic>> checkCategoriesState()
```

### CategoryRepository

```dart
Future<List<Map<String, dynamic>>> getCategoriesImageInfo()
Future<Map<String, dynamic>> migrateImagesToFirebaseStorage()
Future<Map<String, dynamic>> checkImageMigrationStatus()
```

## Notes

- The migration process is **non-blocking** - the app remains responsive
- Images are downloaded in **sequential order** to avoid overwhelming the network
- Each image download has a **30-second timeout**
- Failed images are **logged but don't stop the migration**
- The process is **resumable** - you can run it multiple times safely
- Already migrated images (with Firebase Storage URLs) won't be re-migrated

---

**Last Updated:** April 16, 2026


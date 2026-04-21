import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/services/category_image_migration_service.dart';

class CategoryImageMigrationScreen extends StatefulWidget {
  const CategoryImageMigrationScreen({super.key});

  @override
  State<CategoryImageMigrationScreen> createState() => _CategoryImageMigrationScreenState();
}

class _CategoryImageMigrationScreenState extends State<CategoryImageMigrationScreen> {
  late final CategoryImageMigrationService migrationService;
  Map<String, dynamic>? _status;
  bool _isLoadingStatus = true;

  @override
  void initState() {
    super.initState();
    migrationService = Get.put(CategoryImageMigrationService());
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    setState(() => _isLoadingStatus = true);
    try {
      final status = await migrationService.checkCategoriesState();
      setState(() => _status = status);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load status: $e');
    } finally {
      setState(() => _isLoadingStatus = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Category Image Migration'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadStatus,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Migration Status', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    if (_isLoadingStatus)
                      const Center(child: CircularProgressIndicator())
                    else if (_status != null) ...[
                      _StatusRow(label: 'Total Categories:', value: '${_status!['totalCategories']}'),
                      _StatusRow(label: 'With Images:', value: '${_status!['categoriesWithImages']}'),
                      _StatusRow(label: 'Without Images:', value: '${_status!['categoriesWithoutImages']}'),
                      _StatusRow(label: 'Already Migrated:', value: '${_status!['alreadyMigrated']}'),
                      const Divider(),
                      _StatusRow(
                        label: 'Needs Migration:',
                        value: '${_status!['needsMigration']}',
                        valueColor: _status!['needsMigration'] > 0 ? Colors.orange : Colors.green,
                      ),
                    ] else
                      const Text('Failed to load status.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Obx(() {
                  final isProcessing = migrationService.isProcessing.value;
                  final progressMessage = migrationService.progressMessage.value;
                  final progress = migrationService.migrationProgress.value;

                  return Column(
                    children: [
                      Text('Progress', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 16),
                      if (isProcessing) ...[
                        LinearProgressIndicator(value: progress),
                        const SizedBox(height: 16),
                      ],
                      Text(
                        progressMessage.isEmpty ? 'Ready to migrate' : progressMessage,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: isProcessing ? null : () async {
                          final result = await migrationService.migrateAllCategoryImages();
                          _loadStatus();
                          if (result['success']) {
                            Get.snackbar('Success', result['message'], backgroundColor: Colors.green, colorText: Colors.white);
                          } else {
                            Get.snackbar('Partial/Failed', result['message'], backgroundColor: Colors.orange, colorText: Colors.white);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('Start Migration'),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _StatusRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

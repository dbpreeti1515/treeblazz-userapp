import 'package:get_storage/get_storage.dart';

// class AppLocalStorage {
//   late final GetStorage _storage;
//
//   // Singleton instance
//   static AppLocalStorage? _instance;
//
//   AppLocalStorage._internal();
//
//   // factory AppLocalStorage.instance() {
//   //   _instance ??= AppLocalStorage._internal();
//   //   return _instance!;
//   // }
//   factory AppLocalStorage.instance() {
//     if (_instance == null) {
//       throw Exception("AppLocalStorage not initialized. Call AppLocalStorage.init() first.");
//     }
//     return _instance!;
//   }
//
//
//   // static Future<void> init(String bucketName) async {
//   //   await GetStorage.init(bucketName);
//   //   _instance = AppLocalStorage.instance();
//   //   _instance!._storage = GetStorage(bucketName);
//   // }
//
//   // Reset AppLocalStorage initialization
//   static Future<void> reset() async {
//     await AppLocalStorage.instance().clearAll();
//     _instance = null;
//   }
//
//   //final _storage = GetStorage();
//   static Future<void> init(String bucketName) async {
//     await GetStorage.init(bucketName);
//
//     // Create instance manually without calling instance()
//     _instance ??= AppLocalStorage._internal();
//
//     // Initialize the actual storage
//     _instance!._storage = GetStorage(bucketName);
//   }
//
//
//   // Generic method to save data
//   Future<void> saveData<T>(String key, T value) async {
//     await _storage.write(key, value);
//   }
//
//   // Generic method to read data
//   T? readData<T>(String key) {
//     return _storage.read<T>(key);
//   }
//
//   // Generic method to remove data
//   Future<void> removeData(String key) async {
//     await _storage.remove(key);
//   }
//
//   // Clear all data in storage
//   Future<void> clearAll() async {
//     await _storage.erase();
//   }
// }




import 'package:get_storage/get_storage.dart';

class AppLocalStorage {
  // Private constructor
  AppLocalStorage._internal(this._storage);

  final GetStorage _storage;

  static AppLocalStorage? _instance;

  /// Initialize storage before use
  static Future<void> init(String bucketName) async {
    await GetStorage.init(bucketName);
    _instance ??= AppLocalStorage._internal(GetStorage(bucketName));
  }

  /// Access instance safely
  static AppLocalStorage get instance {
    if (_instance == null) {
      throw Exception("AppLocalStorage not initialized. Call AppLocalStorage.init() first.");
    }
    return _instance!;
  }

  // ✅ Storage operations
  Future<void> saveData<T>(String key, T value) async => await _storage.write(key, value);

  T? readData<T>(String key) => _storage.read<T>(key);

  Future<void> removeData(String key) async => await _storage.remove(key);

  Future<void> clearAll() async => await _storage.erase();

  /// Optional reset if needed
  static Future<void> reset() async {
    if (_instance != null) {
      await _instance!._storage.erase();
      _instance = null;
    }
  }
}



/// *** *** *** *** *** Example *** *** *** *** *** ///

// LocalStorage localStorage = LocalStorage();
//
// // Save data
// localStorage.saveData('username', 'JohnDoe');
//
// // Read data
// String? username = localStorage.readData<String>('username');
// print('Username: $username'); // Output: Username: JohnDoe
//
// // Remove data
// localStorage.removeData('username');
//
// // Clear all data
// localStorage.clearAll();


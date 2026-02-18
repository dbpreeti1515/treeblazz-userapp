import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/shop/stores/repositories/store_repositories.dart';
import 'package:tree_blazz_01/features/shop/stores/view/screens/store_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import 'package:geolocator/geolocator.dart'; // Add geolocator import

class StoreController extends GetxController {
  static StoreController get instance => Get.find();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchStores();
    });
  }

  // -- Variables
  final isLoading = false.obs;
  final RxList<StoreModel> stores = <StoreModel>[].obs;
  final Rx<StoreModel> _selectedStore = StoreModel.empty().obs;
  final RxList<StoreModel> _filteredStores = <StoreModel>[].obs;
  final Rx<Position?> currentPosition =
      Rx<Position?>(null); // Add current position variable

  RxBool productLoading = false.obs;

  // -- Getter
  StoreModel get selectedStore => _selectedStore.value;
  List<StoreModel> get filteredStores => _filteredStores;

  // -- Show Store Details
  void showStoreDetails(StoreModel store) {
    _selectedStore.value = store;
    Get.to(() => StoreDetailScreen(store: _selectedStore.value));
  }

  // -- Fetch Stores
  Future<void> fetchStores() async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // Fetch current location first
      await _getCurrentLocation();

      // fetch stores
      final storeRepo = Get.put(StoreRepositories());
      final stores = await storeRepo.fetchStores();

      // Log fetched data
      stores.toString().log("Fetched Stores : Stores Controller");

      // Assign data to variable
      this.stores.assignAll(stores);
      _filteredStores.assignAll(stores);

      // Sort stores by distance if location is available
      sortStoresByDistance();
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // -- Get Current Location
  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Location services are not enabled don't continue
        // accessing the position and request users of the
        // App to enable the location services.
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // Permissions are denied, next time you could try
          // requesting permissions again (this is also where
          // Android's shouldShowRequestPermissionRationale
          // returned true. According to Android guidelines
          // your App should show an explanatory UI now.
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        return;
      }

      // When we reach here, permissions are granted and we can
      // continue accessing the position of the device.
      currentPosition.value = await Geolocator.getCurrentPosition();
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  // -- Sort Stores by Distance
  void sortStoresByDistance() {
    if (currentPosition.value == null) return;

    _filteredStores.sort((a, b) {
      if (a.address.isEmpty || b.address.isEmpty) return 0;

      double distanceA = Geolocator.distanceBetween(
        currentPosition.value!.latitude,
        currentPosition.value!.longitude,
        a.address[0].latitude.toDouble(),
        a.address[0].longitude.toDouble(),
      );

      double distanceB = Geolocator.distanceBetween(
        currentPosition.value!.latitude,
        currentPosition.value!.longitude,
        b.address[0].latitude.toDouble(),
        b.address[0].longitude.toDouble(),
      );

      return distanceA.compareTo(distanceB);
    });

    // Also sort the main list to keep consistency
    stores.sort((a, b) {
      if (a.address.isEmpty || b.address.isEmpty) return 0;

      double distanceA = Geolocator.distanceBetween(
        currentPosition.value!.latitude,
        currentPosition.value!.longitude,
        a.address[0].latitude.toDouble(),
        a.address[0].longitude.toDouble(),
      );

      double distanceB = Geolocator.distanceBetween(
        currentPosition.value!.latitude,
        currentPosition.value!.longitude,
        b.address[0].latitude.toDouble(),
        b.address[0].longitude.toDouble(),
      );

      return distanceA.compareTo(distanceB);
    });
  }

  // -- Fetch Store By Id
  Future<StoreModel> fetchStoreById(String id) async {
    try {
      final storeRepo = Get.put(StoreRepositories());
      final store = await storeRepo.fetchStoreById(id);
      return store;
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
      return StoreModel.empty();
    }
  }

  // -- Fetch Store Products
  Future<List<NewProductModel>> fetchStoreProducts() async {
    try {
      final id = _selectedStore.value.id;
      productLoading(true);
      final productRepo = ProductRepositories.instance;
      final products = await productRepo.fetchProductsByStoreId(id);
      return products;
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
      return [];
    } finally {
      productLoading(false);
    }
  }

  // Search Products based on query and assign to _filteredProducts
  // void searchProducts(String query) {
  //   if (query.isEmpty) {
  //     _filteredProducts.assignAll(_products);
  //   } else {
  //     _filteredProducts.assignAll(_products.where((product) {
  //       return product.name.toLowerCase().contains(query.toLowerCase()) ||
  //           product.category.name.toLowerCase().contains(query.toLowerCase());
  //     }).toList());
  //   }
  // }

  // -- Search Stores by Name
  void searchStoresByName(String keyword) {
    if (keyword.isEmpty) {
      _filteredStores.assignAll(stores);
      // Re-sort if we have location
      if (currentPosition.value != null) {
        sortStoresByDistance();
      }
    } else {
      _filteredStores.assignAll(stores.where((store) {
        return store.storeName.toLowerCase().contains(keyword.toLowerCase());
      }).toList());
      // Re-sort filtered results? Usually search relevance is more important,
      // but let's keep it consistent with "nearest" request.
      if (currentPosition.value != null) {
        sortStoresByDistance();
      }
    }
  }
}

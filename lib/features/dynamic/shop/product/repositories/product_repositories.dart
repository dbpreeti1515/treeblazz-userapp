import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/products.dart';

class ProductRepositories extends GetxController {
  static ProductRepositories get instance => ProductRepositories();

  // Variables
  final _db = FirebaseFirestore.instance;

  // Fetch Products
  Future<List<NewProductModel>> fetchAllProducts() async {
    try {
      final result = await _db
          .collection("Products")
          .where("published", isEqualTo: true)
          .get();
      return result.docs.map((e) => NewProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }

  // Fetch Featured Products
  Future<List<NewProductModel>> fetchFeaturedProducts() async {
    try {
      final result = await _db
          .collection("Products")
          .where("isFeatured", isEqualTo: true)
          .get();
      return result.docs.map((e) => NewProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }

  // Fetch Popular Products
  Future<List<NewProductModel>> fetchPopularProducts() async {
    try {
      final result = await _db
          .collection("Products")
          .where("isPopular", isEqualTo: true)
          .get();

      return result.docs.map((e) => NewProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }

  // Fetch Product based on Id
  Future<NewProductModel> fetchProductById(String id) async {
    try {
      final result = await _db.collection("Products").doc(id).get();
      return NewProductModel.fromSnapshot(result);
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }

  // Fetch Products based on Category
  Future<List<NewProductModel>> fetchProductsByCategory(String category) async {
    try {
      final result = await _db
          .collection("Products")
          .where("category.name", isEqualTo: category)
          .get();
      return result.docs.map((e) => NewProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }

  // Fetch Store Products by Store Id
  Future<List<NewProductModel>> fetchProductsByStoreId(String storeId) async {
    try {
      final result = await _db
          .collection("Products")
          .where("storeId", isEqualTo: storeId)
          .get();
      return result.docs.map((e) => NewProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }

  // Get Products based on Search Query
  Future<List<NewProductModel>> getFavouriteProducts(
    List<String> productIds,
  ) async {
    try {
      final result = await _db
          .collection("Products")
          .where(FieldPath.documentId, whereIn: productIds)
          .get();
      return result.docs.map((e) => NewProductModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      rethrow;
      //throw 'Something went wrong. Please try again';
    }
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';

class StoreRepositories extends GetxController {
  static StoreRepositories get instance => Get.find<StoreRepositories>();

  // Variables
  final _db = FirebaseFirestore.instance;

  // Fetch Stores
  Future<List<StoreModel>> fetchStores() async {
    try {
      final result = await _db
          .collection("Stores")
          .where("openOrClose", isEqualTo: true)
          .get();
      return result.docs.map((e) => StoreModel.fromFirestore(e)).toList();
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

  // Fetch Store By id
  Future<StoreModel> fetchStoreById(String id) async {
    try {
      final result = await _db.collection("Stores").doc(id).get();
      return StoreModel.fromFirestore(result);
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
}

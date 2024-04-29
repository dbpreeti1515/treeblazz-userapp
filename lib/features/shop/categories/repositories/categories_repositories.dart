import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/data/models/promo_banners.dart';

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
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/features/static/pages/model/app_page_model.dart';

class AppPagesRepo extends GetxController {
  static AppPagesRepo get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Function to Terms and Conditions
  Future<AppPageModel> fetchTnc() async {
    try {
      final documentSnapshot = await _db
          .collection("Pages")
          .where('name', isEqualTo: 'Terms and Conditions')
          .get();
      if (documentSnapshot.docs.isNotEmpty) {
        return AppPageModel.fromFirestore(documentSnapshot.docs.first);
      } else {
        return AppPageModel.empty();
      }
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

  // Function to Privacy Policy
  Future<AppPageModel> fetchPrivacyPolicy() async {
    try {
      final documentSnapshot = await _db
          .collection("Pages")
          .where('name', isEqualTo: 'Privacy Policy')
          .get();
      if (documentSnapshot.docs.isNotEmpty) {
        return AppPageModel.fromFirestore(documentSnapshot.docs.first);
      } else {
        return AppPageModel.empty();
      }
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

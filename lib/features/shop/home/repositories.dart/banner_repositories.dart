import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/promo_banners.dart';

class BannerReposistory extends GetxController {
  static BannerReposistory get instance => BannerReposistory();

  // Variables
  final _db = FirebaseFirestore.instance;

  // Fetch all Banners and add today's date/time to each model
  Future<List<BannerModel>> fetchBanners() async {
    try {
      final result = await _db.collection("Banners").get();
      final now = DateTime.now();
      return result.docs.map((e) {
        final model = BannerModel.fromFirestore(e);
        // Add today's date/time if not present
        return model.createdAt == null
            ? BannerModel(
                id: model.id,
                isActive: model.isActive,
                imageUrl: model.imageUrl,
                targetScreen: model.targetScreen,
                targetValue: model.targetValue,
                priority: model.priority,
                createdAt: now,
              )
            : model;
      }).toList();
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

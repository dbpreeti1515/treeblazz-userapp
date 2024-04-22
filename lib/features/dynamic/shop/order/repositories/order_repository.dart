import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';

class OrderRepository extends GetxController {
  static OrderRepository get instance => OrderRepository();

  // Variables
  final _db = FirebaseFirestore.instance;
  final userId = AuthRepository.instance.authUser!.uid;

  // Fetch Products
  Future<List<OrderModel>> fetchOrders() async {
    try {
      final result = await _db
          .collection("Orders")
          .where("cart.userId", isEqualTo: userId)
          .get();
      return result.docs.map((e) => OrderModel.fromSnapshot(e)).toList();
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
  Future<void> placeOrder(OrderModel order) async {
    try {
      if (userId.isEmpty) {
        throw 'User not found';
      }
      await _db.collection("Orders").doc(order.id).set(order.toJson());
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
  Future<void> cancelOrder(String orderId) async {
    try {
      if (userId.isEmpty) {
        throw 'User not found';
      }
      // final result = await _db
      //     .collection("Orders")
      //     .where("cart.userId", isEqualTo: userId)
      //     .get();
      // for (var doc in result.docs) {
      //   await doc.reference.delete();
      // }
      final result = await _db.collection("Orders").doc(orderId).get();
      await result.reference.delete();
      await _db.collection("Users").doc(userId).update({
        "ordersId": FieldValue.arrayRemove(
            result.data()!['orderId'].map((e) => e.id).toList())
      });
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
  Future<OrderModel> fetchOrderById(String id) async {
    try {
      final result = await _db.collection("Orders").doc(id).get();
      return OrderModel.fromSnapshot(result);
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

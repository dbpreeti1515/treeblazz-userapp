import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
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
          .where("userId", isEqualTo: AuthRepository.instance.authUser!.uid)  // Changed from "cart.userId" to "userId"
          .get();

      return result.docs.map((e) => OrderModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e, stackTrace) {
      print('Stack trace: $stackTrace');
      print(e);
      throw 'Something went wrong. Please try again';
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
  Future<OrderModel> fetchOrderById(String? id) async {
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

  // Update any field in specific Store Collections
  Future<void> updateSingleField(orderId, Map<String, dynamic> json) async {
    try {
      await _db.collection("Orders").doc(orderId).update(json);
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
  Future<void> createOrderAndUpdateStock(OrderModel order) async {
    try {
      await _db.runTransaction((transaction) async {
        // Create a new order document
        DocumentReference newOrderRef = _db.collection("Orders").doc(order.id);
        transaction.set(newOrderRef, order.toJson());

        // Loop through all sub-orders and their items
        for (final subOrder in order.subOrders) {
          for (final item in subOrder.items) {
            DocumentReference<Map<String, dynamic>> productRef =
            _db.collection('Products').doc(item.product.id);

            // Get current product snapshot within the transaction
            DocumentSnapshot<Map<String, dynamic>> productSnapshot =
            await transaction.get(productRef);

            final productData = productSnapshot.data();
            if (productData == null) {
              throw Exception('Product not found: ${item.product.id}');
            }

            int currentQuantity = productData['availableQuantity'] ?? 0;
            int newQuantity = currentQuantity - item.quantity;

            if (newQuantity < 0) {
              throw Exception(
                  'Insufficient stock for product ${item.product.name}');
            }

            // Update product stock
            transaction.update(productRef, {'availableQuantity': newQuantity});
          }
        }
      });

      print('Transaction successfully committed.');
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again: $e';
    }
  }


// Future<void> createOrderAndUpdateStock(OrderModel order) async {
  //   try {
  //     print(order.cart.items.length);
  //     // Run a transaction
  //     _db.runTransaction((transaction) async {
  //       // Create a new order document
  //       DocumentReference newOrderRef = _db.collection("Orders").doc(order.id);
  //       transaction.set(newOrderRef, order.toJson());
  //
  //       for (CartItemModel item in order.cart.items) {
  //         DocumentReference<Map<String, dynamic>> productRef =
  //             _db.collection('Products').doc(item.product.id);
  //
  //         // Fetch the current product data
  //         DocumentSnapshot<Map<String, dynamic>> productSnapshot =
  //             await transaction.get(productRef);
  //         Map<String, dynamic>? productData = productSnapshot.data();
  //
  //         if (productData != null) {
  //           // Calculate the new available quantity for the product
  //           int currentQuantity = productData['availableQuantity'] ?? 0;
  //           int newQuantity = currentQuantity - item.quantity;
  //
  //           // Update the available quantity in the product document
  //           transaction.update(productRef, {'availableQuantity': newQuantity});
  //         } else {
  //           print('Product data not found for ID: ${item.product.id}');
  //           // Handle the case where product data is not found
  //         }
  //       }
  //     }).then((_) {
  //       print('Transaction successfully committed.');
  //     }).catchError((error) {
  //       print('Transaction failed: $error');
  //       // Handle error gracefully
  //     });
  //   } on FirebaseException catch (e) {
  //     throw AppFirebaseException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const FormatExceptionHandler();
  //   } on PlatformException catch (e) {
  //     throw PlatformExceptionHandler(e.code).message;
  //   } catch (e) {
  //     throw 'Something wen wrong. Please try again';
  //   }
  // }
}

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/delivery_options_model.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/order_status_history_model.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/features/shop/order/controller/payment_controller.dart';
import 'package:tree_blazz_01/features/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/helper/random_orderId_generator.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

import '../../../../data/tax/state_tax.dart';
import '../../checkout/controller/checkout_controller.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/data/models/delivery_options_model.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/order_status_history_model.dart';
import 'package:tree_blazz_01/data/models/order_item_model.dart';
import 'package:tree_blazz_01/data/models/sub_order_model.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/features/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/helper/random_orderId_generator.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';
import '../../../../data/tax/state_tax.dart';
import '../../checkout/controller/checkout_controller.dart';
import 'package:http/http.dart'as http;

import '../view/widget/payment_bottomsheet.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find<OrderController>();
  final cartController = Get.put(CartController());
  final addressController = Get.put(AddressController());
  final checkoutController = Get.put(CheckoutController());
  final userController = UserController.instance;
  final storeController = Get.put(StoreController());
  final orderRepo = Get.put(OrderRepository());
  final paymentPage = Get.put(AeroPayServiceController());
  @override
  void onInit() async {

    await fetchOrders();

    super.onInit();
  }



  RxBool isOrderPlacingLoading = false.obs;
  RxBool isOrderFetchingLoading = false.obs;
  RxList<OrderModel> orders = <OrderModel>[].obs;
  Rx<OrderModel> selectedOrder = OrderModel.empty().obs;

  void setSelectedOrder(OrderModel order) {
    selectedOrder.value = order;
  }

  // Helper: Fetch store address by id
  Future<AddressModel> fetchStoreAddress(String storeId) async {
    final address = await storeController.fetchStoreById(storeId);
    return address.address.first;
  }

  // Helper: Create DeliveryOptionModel (same for all suborders here)
  DeliveryOptionModel getDeliveryOption() {
    final deliveryOption = DeliveryOptionModel(
      deliveryOption: checkoutController.isScheduleVisible.value
          ? DeliveryOption.schedule
          : DeliveryOption.now,
      deliveryTime: checkoutController.isScheduleVisible.value
          ? "${checkoutController.date.value} ${checkoutController.time.value}"
          : DateTime.now().toString(),
      deliveryDate: checkoutController.isScheduleVisible.value
          ? checkoutController.date.value
          : DateTime.now().toString(),
    );
    return deliveryOption;
  }

  // Helper: Build order status history
  List<OrderStatusHistory> buildStatusHistory() {
    return [
      OrderStatusHistory(
        status: NewOrderStatus.placed,
        startDate: DateTime.now(),
        reason: "Order successfully placed by user.",
      ),
    ];
  }

  // --- NEW --- Build SubOrders from Cart grouped by storeId
  Future<List<SubOrderModel>> buildSubOrdersFromCart() async {
    final Map<String, List<CartItemModel>> itemsGroupedByStore = {};


    for (final item in cartController.cartItems) {
      itemsGroupedByStore.putIfAbsent(item.product.storeId, () => []);
      itemsGroupedByStore[item.product.storeId]!.add(item);
    }

    List<SubOrderModel> subOrders = [];

    for (final entry in itemsGroupedByStore.entries) {
      final storeId = entry.key;
      final items = entry.value;

      final storeAddress = await fetchStoreAddress(storeId);
      final deliveryOption = getDeliveryOption();

      // Convert CartItemModel to OrderItemModel
      final orderItems = items
          .map((cartItem) => OrderItemModel(
        statusHistory: buildStatusHistory(),
        product: cartItem.product,
        quantity: cartItem.quantity,
        rating: cartItem.rating ?? 0,
      ))
          .toList();

      subOrders.add(SubOrderModel(
        id: generateOrderID(

          userController.user.value.id,
            storeId, items.first.product.id),
        userId: userController.user.value.id,
        paymentId: '', // Assuming paymentId is not used here
        statusHistory: buildStatusHistory(),
        assignedDriverId: '', // Assuming no driver assigned yet
        shipment: null, // Assuming no shipment details yet
        storeId: storeId,
        deliveryAddress: addressController.selectedAddressModel.value,
       // pickupAddress: storeAddress,
        deliveryOption: deliveryOption,
        items: orderItems,
        pickUpAddress: storeAddress
      ));
     subOrders.forEach((subOrder) {
       print("SubOrder ID: ${subOrder.pickUpAddress.toJson()}");

      });
    }

    return subOrders;
  }
  void paymentSuccess() {
    isOrderPlacingLoading.value = true;
    paymentPage.handlePayment(cartController.orderTotal.value);
   // placeOrder();
    isOrderPlacingLoading.value = true;
  }

  // --- PLACE ORDER ---
  Future<void> placeOrder(BuildContext context) async {
    try {
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }
      cartController.loadCartItems();

      if (cartController.cartItems.isEmpty) {
        MySnackBar.showWarning(
          title: "Cart is Empty",
          message: "Please add some items to cart to place order.",
        );
        return;
      }

      if (checkoutController.isScheduleVisible.value &&
          (checkoutController.date.isEmpty || checkoutController.time.isEmpty)) {
        MySnackBar.showWarning(
          title: "Select Date and Time",
          message: "Please select date and time for scheduling your order.",
        );
        return;
      }

      if (addressController.selectedAddressModel.value.address.isEmpty) {
        MySnackBar.showWarning(
          title: "Select Address",
          message: "Please select address to place order.",
        );
        return;
      }

      // FullScreenLoader.openLoadingDialog(
      //   "Processing Order...",
      //   AppImages.loadingAnimation,
      // );

      showModalBottomSheet(
        context: context,
        isScrollControlled: true, // To adjust the height
        backgroundColor: Colors.white,
        builder: (context) => BankConnectBottomSheet(),
      );


    //   // Generate unique order ID
    //   final orderId = generateOrderID(
    //     userController.user.value.id,
    //     cartController.cartItems.first.product.storeId,
    //     cartController.cartItems.first.product.id,
    //   );
    //
    //   // Build suborders
    //   final subOrders = await buildSubOrdersFromCart();
    //   print('Suborders:--- $subOrders');
    //
    //   // Create order model with new subOrders list and other info
    //   final orderModel = OrderModel(
    //     id: orderId,
    //     userId: userController.user.value.id,
    //     subOrders: subOrders,
    //     placedAt: DateTime.now(),
    //     statusHistory: buildStatusHistory(),
    //   );
    //
    //
    //   // Place order on Firestore DB
    //   await orderRepo.placeOrder(orderModel).onError(
    //         (error, stackTrace) => throw stackTrace!,
    //   );
    //
    //   // Update stock for all products in cart
    //   await ProductRepositories.instance.updateProductStock(cartController.cartItems);
    //
    //   orderModel.toJson().log("Order Details : Order Controller");
    //
    //
    //   // Clear cart after order placed
    //   cartController.clearCart();
    //
    //   FullScreenLoader.stopLoading();
    //
    //   MySnackBar.showSuccess(
    //     title: 'Congratulations',
    //     message: 'Your order has been placed successfully.',
    //   );
    //
    //   // Add new order at the start of orders list
     //orders.insert(0, orderModel);
    // orders.refresh();
    //
    //   // Navigate to OrderPlacedScreen
    //   Get.to(() => const OrderPlacedScreen());



    } catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      print('Error placing order: $e and stack trace: $stackTrace');
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    }
  }

  // Fetch all orders of the user
  Future<void> fetchOrders() async {
    try {
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      isOrderFetchingLoading.value = true;

      orders.value = await orderRepo.fetchOrders().onError((error, stackTrace) {
        print('Error fetching orders: $error');
        return throw stackTrace!;
      });

      print('Fetched ${orders.length} orders');
    } catch (e) {
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    } finally {
      isOrderFetchingLoading.value = false;
    }
  }
  Future<void> sendPayment({
    required double totalAmount, // Total amount for the order
    required String storeId,     // Store's user account ID
    required String appOwnerId,  // App owner's user account ID
    required String taxAccountId, // Tax's account ID
    required String token,       // Authorization token for Aeropay API
  }) async {
    // Split the amount
    double storeShare = totalAmount * 0.7; // 70% for store owner
    double taxShare = totalAmount * 0.1;   // 10% for tax
    double appShare = totalAmount * 0.2;   // 20% for app owner

    // Display amounts (optional, for debugging purposes)
    print("Store Share: \$${storeShare.toStringAsFixed(2)}");
    print("Tax Share: \$${taxShare.toStringAsFixed(2)}");
    print("App Owner Share: \$${appShare.toStringAsFixed(2)}");

    // Send the payment to the store owner
    await processPayment(storeShare, storeId, token, 'Store Payment');

    // Send the payment to the tax account
    await processPayment(taxShare, taxAccountId, token, 'Tax Payment');

    // Send the payment to the app owner
    await processPayment(appShare, appOwnerId, token, 'App Owner Payment');

    // Optionally, store this transaction in Firestore
    await storePaymentData(
      totalAmount,
      storeShare,
      taxShare,
      appShare,
      storeId,
      taxAccountId,
      appOwnerId,
    );
  }
  Future<void> processPayment(double amount, String userAccount, String token, String description) async {
    try {
      final url = Uri.parse('https://api.sandbox-pay.aero.inc/linkAccountFromAggregator');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'accept': 'application/json',
          'authorizationToken': 'Bearer $token', // Replace with your actual token
        },
        body: json.encode({
          'amount': amount,
          'user_account': userAccount,
          'description': description, // Description for tracking the payment type
        }),
      );

      if (response.statusCode == 200) {
        print('Payment processed successfully: \$${amount.toStringAsFixed(2)} to $userAccount');
      } else {
        print('Payment failed: ${response.body}');
      }
    } catch (e) {
      print('Error processing payment: $e');
    }
  }

  Future<void> storePaymentData(
      double totalAmount,
      double storeShare,
      double taxShare,
      double appShare,
      String storeId,
      String taxAccountId,
      String appOwnerId,
      ) async {
    try {
      await FirebaseFirestore.instance.collection('payments').add({
        'totalAmount': totalAmount,
        'storeShare': storeShare,
        'taxShare': taxShare,
        'appShare': appShare,
        'storeId': storeId,
        'taxAccountId': taxAccountId,
        'appOwnerId': appOwnerId,
        'timestamp': FieldValue.serverTimestamp(),
      });
      print('Payment data stored in Firestore successfully!');
    } catch (e) {
      print('Error storing payment data: $e');
    }
  }


// Upload tax data (unchanged)
  // Future<void> uploadTaxData() async {
  //   try {
  //     final firestore = FirebaseFirestore.instance;
  //     for (var state in StateTax.taxData.keys) {
  //       await firestore
  //           .collection('StateTaxRates')
  //           .doc(state)
  //           .set(StateTax.taxData[state]!, SetOptions(merge: true));
  //     }
  //     print('Tax data uploaded successfully!');
  //   } catch (e) {
  //     print('Error uploading tax data: $e');
  //   }
  // }
}

// const Map<String, String> fullToAbbreviation = {
//   'Alabama': 'AL',
//   'Alaska': 'AK',
//   'Arizona': 'AZ',
//   'Arkansas': 'AR',
//   'California': 'CA',
//   'Colorado': 'CO',
//   'Connecticut': 'CT',
//   'Delaware': 'DE',
//   'Florida': 'FL',
//   'Georgia': 'GA',
//   'Hawaii': 'HI',
//   'Idaho': 'ID',
//   'Illinois': 'IL',
//   'Indiana': 'IN',
//   'Iowa': 'IA',
//   'Kansas': 'KS',
//   'Kentucky': 'KY',
//   'Louisiana': 'LA',
//   'Maine': 'ME',
//   'Maryland': 'MD',
//   'Massachusetts': 'MA',
//   'Michigan': 'MI',
//   'Minnesota': 'MN',
//   'Mississippi': 'MS',
//   'Missouri': 'MO',
//   'Montana': 'MT',
//   'Nebraska': 'NE',
//   'Nevada': 'NV',
//   'New Hampshire': 'NH',
//   'New Jersey': 'NJ',
//   'New Mexico': 'NM',
//   'New York': 'NY',
//   'North Carolina': 'NC',
//   'North Dakota': 'ND',
//   'Ohio': 'OH',
//   'Oklahoma': 'OK',
//   'Oregon': 'OR',
//   'Pennsylvania': 'PA',
//   'Rhode Island': 'RI',
//   'South Carolina': 'SC',
//   'South Dakota': 'SD',
//   'Tennessee': 'TN',
//   'Texas': 'TX',
//   'Utah': 'UT',
//   'Vermont': 'VT',
//   'Virginia': 'VA',
//   'Washington': 'WA',
//   'West Virginia': 'WV',
//   'Wisconsin': 'WI',
//   'Wyoming': 'WY',
// };

// Future<void> uploadTaxData() async {
//   try {
//     final firestore = FirebaseFirestore.instance;
//
//     for (var state in StateTax.taxData.keys) {
//       final cleanStateName = state.replaceAll(RegExp(r'\s*\(.*?\)'), '').trim();
//       final stateCode = fullToAbbreviation[cleanStateName];
//
//       final data = {
//         ...StateTax.taxData[state]!,
//         'state': cleanStateName,
//         'stateCode': stateCode ?? '',
//       };
//
//       await firestore
//           .collection('StateTaxRates')
//           .doc(cleanStateName)
//           .set(data, SetOptions(merge: true));
//     }
//
//     print('Tax data uploaded successfully!');
//   } catch (e) {
//     print('Error uploading tax data: $e');
//   }
// }



// class OrderController extends GetxController {
//   static OrderController get instance => Get.find<OrderController>();
//   final cartController = Get.put(CartController());
//   final addressController = Get.put(AddressController());
//   final checkoutController = Get.put(CheckoutCotroller());
//   final userController = UserController.instance;
//   final storeController = Get.put(StoreController());
//   final orderRepo = Get.put(OrderRepository());
//
//   @override
//   void onInit() async {
//     await fetchOrders();
//     super.onInit();
//   }
//
//   // -- Variables
//   RxBool isOrderPlacingLoading = false.obs;
//   RxBool isOrderFetchingLoading = false.obs;
//   RxList<OrderModel> orders = <OrderModel>[].obs;
//   Rx<OrderModel> selectedOrder = OrderModel.empty().obs;
//
//   // -- Getters
//   // OrderModel get selectedOrder => _selectedOrder.value;
//
//   // -- Set Selected Order
//   void setSelectedOrder(OrderModel order) {
//     selectedOrder.value = order;
//   }
//
//   // -- Get Store By Id
//   Future<AddressModel> fetchStoreAddress(String storeId) async {
//     final address = await storeController.fetchStoreById(storeId);
//
//     // Fetch Store Address
//     return address.address.first;
//   }
//
//   // -- Set Cart
//   CartModel setCart() {
//     final cart = CartModel(
//       userId: userController.user.value.id,
//       storeId: cartController.cartItems
//           .map((item) => item.product.storeId)
//           .toSet()
//           .toList(),
//       items: cartController.cartItems,
//       subTotal: cartController.totalCartAmount.value,
//       tax: cartController.orderTax.value,
//       promoCode: cartController.isPromoCodeApplied.value
//           ? cartController.promoController.text
//           : '',
//       discount: cartController.orderDiscount.value,
//       shipping: cartController.orderShipping.value,
//       total: cartController.orderTotal.value,
//     );
//     return cart;
//   }
//
//   // -- Set Delivery Options
//   DeliveryOptionModel setDeliveryOption() {
//     final deliveryOption = DeliveryOptionModel(
//       deliveryOption: checkoutController.isScheduleVisible.value
//           ? DeliveryOption.schedule
//           : DeliveryOption.now,
//       deliveryTime: checkoutController.isScheduleVisible.value
//           ? "${checkoutController.date.value} ${checkoutController.time.value}"
//           : DateTime.now().toString(),
//       deliveryDate: checkoutController.isScheduleVisible.value
//           ? checkoutController.date.value
//           : DateTime.now().toString(),
//     );
//     return deliveryOption;
//   }
//
//   // -- Set Status History
//   List<OrderStatusHistory> setOrderStatusHistory() {
//     final statusHistory = OrderStatusHistory(
//       status: NewOrderStatus.placed,
//       startDate: DateTime.now(),
//       reason: "Order Successfully Placed by User.",
//     );
//     return [statusHistory];
//   }
//
//   // -- Place Order
//   Future placeOrder() async {
//     try {
//       // Check Internet connectivity
//       final isConnected = await NetworkManager.instance.isConnected();
//       if (!isConnected) {
//         MySnackBar.customToast(
//           message: AppText.noInternetMessage,
//         );
//         return;
//       }
//
//       if (cartController.cartItems.isEmpty) {
//         MySnackBar.showWarning(
//             title: "Cart is Empty",
//             message: "Please add some items to cart to place order.");
//         return;
//       }
//
//       if (checkoutController.isScheduleVisible.value &&
//           (checkoutController.date.isEmpty ||
//               checkoutController.time.isEmpty)) {
//         MySnackBar.showWarning(
//             title: "Select Date and Time",
//             message: "Please select date and time for scheduling your order.");
//         return;
//       }
//
//       if (addressController.selectedAddressModel.value.address.isEmpty) {
//         MySnackBar.showWarning(
//             title: "Select Address",
//             message: "Please select address to place order.");
//         return;
//       }
//
//       // Start Loading
//       FullScreenLoader.openLoadingDialog(
//         "Processing Order...",
//         AppImages.loadingAnimation,
//       );
//
//       // -- Fetch store address
//       final pickupAddress = await fetchStoreAddress(
//         cartController.cartItems.first.product.storeId,
//       );
//
//       // -- Generate Order Id
//       final orderId = generateOrderID(
//         userController.user.value.id,
//         cartController.cartItems.first.product.storeId,
//         cartController.cartItems.first.product.id,
//       );
//
//       // Order Model
//       final orderModel = OrderModel(
//         id: orderId,
//         cart: setCart(),
//         deliveryOption: setDeliveryOption(),
//         paymentId: '',
//         deliveryAddress: addressController.selectedAddressModel.value,
//         pickupAddress: pickupAddress,
//         placedAt: DateTime.now(),
//         statusHistory: setOrderStatusHistory(),
//       );
//
//       // Placing order on Firestore DB
//       await orderRepo
//           .placeOrder(orderModel)
//           .onError((error, stackTrace) => throw stackTrace);
//
//       // Update Product Stock
//       await ProductRepositories.instance.updateProductStock(
//         cartController.cartItems,
//       );
//
//       orderModel.toJson().log("Order Details : Order Controller");
//
//       // Clear Cart
//       cartController.clearCart();
//
//       // Remove Loader
//       FullScreenLoader.stopLoading();
//
//       // Show Success Message
//       MySnackBar.showSuccess(
//         title: 'Congratulations',
//         message: 'Your order has been placed successfully.',
//       );
//
//       // Add Order to Orders List
//       orders.insert(0, orderModel);
//       orders.refresh();
//
//       // Navigate to Order Placed Screen
//       Get.to(() => const OrderPlacedScreen());
//     } catch (e, stackTrace) {
//       // Remove Loader
//       FullScreenLoader.stopLoading();
//       print('Error placing order: $e and stack trace: $stackTrace');
//       // Show some Generic Error to the user'
//       MySnackBar.showError(title: "Oh snap!", message: e.toString());
//     }
//   }
//
//
//
//
//   // -- Fetch Orders
//   Future<void> fetchOrders() async {
//     try {
//       print('1');
//       // Check Internet connectivity
//       final isConnected = await NetworkManager.instance.isConnected();
//       if (!isConnected) {
//         MySnackBar.customToast(
//           message: AppText.noInternetMessage,
//         );
//         return;
//       }
//       print('2');
//
//       isOrderFetchingLoading.value = true;
//
//       orders.value = await orderRepo.fetchOrders().onError((error, stackTrace) {
//
//         print(
//             '------here are the orders ${orders.length} $error and $stackTrace');
//         return throw stackTrace;
//       });
//       print('+++++++++ here is orders ${orders.length} and ${orders}');
//     } catch (e) {
//       MySnackBar.showError(title: "Oh snap!", message: e.toString());
//     } finally {
//       isOrderFetchingLoading.value = false;
//     }
//   }
//
//
//
//   Future<void> uploadTaxData() async {
//     try {
//
//
//       // Get reference to the Firestore collection
//       final firestore = FirebaseFirestore.instance;
//
//       // Loop through each state and upload to Firestore
//       for (var state in StateTax.taxData.keys) {
//         await firestore.collection('StateTaxRates').doc(state).set(StateTax.taxData[state]!, SetOptions(merge: true));
//       }
//
//       print('Tax data uploaded successfully!');
//     } catch (e) {
//       print('Error uploading tax data: $e');
//     }
//   }






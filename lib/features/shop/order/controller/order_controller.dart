import 'package:cloud_firestore/cloud_firestore.dart';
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

class OrderController extends GetxController {
  static OrderController get instance => Get.find<OrderController>();
  final cartController = Get.put(CartController());
  final addressController = Get.put(AddressController());
  final checkoutController = Get.put(CheckoutCotroller());
  final userController = UserController.instance;
  final storeController = Get.put(StoreController());
  final orderRepo = Get.put(OrderRepository());

  @override
  void onInit() async {
    await fetchOrders();
    super.onInit();
  }

  // -- Variables
  RxBool isOrderPlacingLoading = false.obs;
  RxBool isOrderFetchingLoading = false.obs;
  RxList<OrderModel> orders = <OrderModel>[].obs;
  Rx<OrderModel> selectedOrder = OrderModel.empty().obs;

  // -- Getters
  // OrderModel get selectedOrder => _selectedOrder.value;

  // -- Set Selected Order
  void setSelectedOrder(OrderModel order) {
    selectedOrder.value = order;
  }

  // -- Get Store By Id
  Future<AddressModel> fetchStoreAddress(String storeId) async {
    final address = await storeController.fetchStoreById(storeId);

    // Fetch Store Address
    return address.address.first;
  }

  // -- Set Cart
  CartModel setCart() {
    final cart = CartModel(
      userId: userController.user.value.id,
      storeId: cartController.cartItems
          .map((item) => item.product.storeId)
          .toSet()
          .toList(),
      items: cartController.cartItems,
      subTotal: cartController.totalCartAmount.value,
      tax: cartController.orderTax.value,
      promoCode: cartController.isPromoCodeApplied.value
          ? cartController.promoController.text
          : '',
      discount: cartController.orderDiscount.value,
      shipping: cartController.orderShipping.value,
      total: cartController.orderTotal.value,
    );
    return cart;
  }

  // -- Set Delivery Options
  DeliveryOptionModel setDeliveryOption() {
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

  // -- Set Status History
  List<OrderStatusHistory> setOrderStatusHistory() {
    final statusHistory = OrderStatusHistory(
      status: NewOrderStatus.placed,
      startDate: DateTime.now(),
      reason: "Order Successfully Placed by User.",
    );
    return [statusHistory];
  }

  // -- Place Order
  Future placeOrder() async {
    try {
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        return;
      }

      if (cartController.cartItems.isEmpty) {
        MySnackBar.showWarning(
            title: "Cart is Empty",
            message: "Please add some items to cart to place order.");
        return;
      }

      if (checkoutController.isScheduleVisible.value &&
          (checkoutController.date.isEmpty ||
              checkoutController.time.isEmpty)) {
        MySnackBar.showWarning(
            title: "Select Date and Time",
            message: "Please select date and time for scheduling your order.");
        return;
      }

      if (addressController.selectedAddressModel.value.address.isEmpty) {
        MySnackBar.showWarning(
            title: "Select Address",
            message: "Please select address to place order.");
        return;
      }

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing Order...",
        AppImages.loadingAnimation,
      );

      // -- Fetch store address
      final pickupAddress = await fetchStoreAddress(
        cartController.cartItems.first.product.storeId,
      );

      // -- Generate Order Id
      final orderId = generateOrderID(
        userController.user.value.id,
        cartController.cartItems.first.product.storeId,
        cartController.cartItems.first.product.id,
      );

      // Order Model
      final orderModel = OrderModel(
        id: orderId,
        cart: setCart(),
        deliveryOption: setDeliveryOption(),
        paymentId: '',
        deliveryAddress: addressController.selectedAddressModel.value,
        pickupAddress: pickupAddress,
        placedAt: DateTime.now(),
        statusHistory: setOrderStatusHistory(),
      );

      // Placing order on Firestore DB
      await orderRepo
          .placeOrder(orderModel)
          .onError((error, stackTrace) => throw stackTrace);

      // Update Product Stock
      await ProductRepositories.instance.updateProductStock(
        cartController.cartItems,
      );

      orderModel.toJson().log("Order Details : Order Controller");

      // Clear Cart
      cartController.clearCart();

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Your order has been placed successfully.',
      );

      // Add Order to Orders List
      orders.insert(0, orderModel);
      orders.refresh();

      // Navigate to Order Placed Screen
      Get.to(() => const OrderPlacedScreen());
    } catch (e, stackTrace) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      print('Error placing order: $e and stack trace: $stackTrace');
      // Show some Generic Error to the user'
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    }
  }




  // -- Fetch Orders
  Future<void> fetchOrders() async {
    try {
      print('1');
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        return;
      }
      print('2');

      isOrderFetchingLoading.value = true;

      orders.value = await orderRepo.fetchOrders().onError((error, stackTrace) {

        print(
            '------here are the orders ${orders.length} $error and $stackTrace');
        return throw stackTrace;
      });
      print('+++++++++ here is orders ${orders.length} and ${orders}');
    } catch (e) {
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    } finally {
      isOrderFetchingLoading.value = false;
    }
  }



  Future<void> uploadTaxData() async {
    try {


      // Get reference to the Firestore collection
      final firestore = FirebaseFirestore.instance;

      // Loop through each state and upload to Firestore
      for (var state in StateTax.taxData.keys) {
        await firestore.collection('StateTaxRates').doc(state).set(StateTax.taxData[state]!, SetOptions(merge: true));
      }

      print('Tax data uploaded successfully!');
    } catch (e) {
      print('Error uploading tax data: $e');
    }
  }


}



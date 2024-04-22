import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/delivery_options_model.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/order_status_history_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/checkout/view/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';
import 'package:uuid/uuid.dart';

import '../../checkout/controller/checkout_controller.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find<OrderController>();
  final cartController = CartController.instance;
  final addressController = Get.put(AddressController());
  final checkoutController = Get.put(CheckoutCotroller());
  final userController = UserController.instance;
  final storeController = Get.put(StoreController());
  final orderRepo = Get.put(OrderRepository());

  @override
  void onInit() {
    fetchOrders();
    super.onInit();
  }

  // -- Variables
  RxBool isOrderPlacingLoading = false.obs;
  RxBool isOrderFetchingLoading = false.obs;
  RxList<OrderModel> orders = <OrderModel>[].obs;

  // -- Get Store By Id
  Future<AddressModel> fetchStoreAddress(String storeId) async {
    final address = await storeController.fetchStoreById(storeId);

    // Fetch Store Address
    return address.address.first;
  }

  // -- Place Order
  Future placeOrder() async {
    try {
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

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing Order...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // -- Cart Model
      final cart = CartModel(
        userId: userController.user.value.id,
        storeId: cartController.cartItems.first.storeId,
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

      // -- Deliver Method Option Model
      final deliveryOption = DeliveryOptionModel(
        deliveryOption: checkoutController.isScheduleVisible.value
            ? DeliveryOption.schedule
            : DeliveryOption.now,
        deliveryTime: checkoutController.isScheduleVisible.value
            ? "${checkoutController.date.value} ${checkoutController.time.value}"
            : DateTime.now().toString(),
      );

      // -- fetch store address
      final pickupAddress =
          await fetchStoreAddress(cartController.cartItems.first.storeId);

      // Order Model
      final orderModel = OrderModel(
        id: const Uuid().v4(),
        cart: cart,
        deliveryOption: deliveryOption,
        paymentId: '',
        deliveryAddress: addressController.selectedAddressModel.value,
        pickupAddress: pickupAddress,
        review: RatingReviewModel.empty(),
        placedAt: DateTime.now(),
        statusHistory: [
          OrderStatusHistory(
              status: NewOrderStatus.placed,
              startDate: DateTime.now(),
              reason: "Order Successfully Placed by User."),
        ],
      );

      // Placing order on Firestore DB
      await orderRepo.placeOrder(orderModel);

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

      //
      Get.to(() => OrderPlacedScreen());
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    }
  }

  // -- Fetch Orders
  Future<List<OrderModel>> fetchOrders() async {
    try {
      isOrderFetchingLoading.value = true;
      orders.value = await orderRepo.fetchOrders().onError((error, stackTrace) {
        return throw stackTrace;
      });
      return orders;
    } catch (e) {
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
      return [];
    } finally {
      isOrderFetchingLoading.value = false;
    }
  }

  // -- Cancel Order
}

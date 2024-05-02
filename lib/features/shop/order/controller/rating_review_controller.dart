import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class RatingReviewController extends GetxController {
  static RatingReviewController get instance => Get.find();
  final productRepo = ProductRepositories.instance;
  final userController = UserController.instance;
  final orderController = OrderController.instance;

  // Variables
  final reviewController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // -- Create Review Json
  RatingReviewModel createReviewJson(dynamic rating, String orderId) {
    final user = userController.user.value;
    final ratings = RatingReviewModel(
      userId: userController.user.value.id,
      userName: user.userName,
      userImage: user.profilePicture,
      orderId: orderId,
      review: reviewController.text,
      rating: rating.toString(),
      date: DateTime.now().toString(),
    );
    return ratings;
  }

  // Post Review For Product
  Future<void> postReviews(OrderModel order) async {
    try {
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );

        return;
      }
      // -- Check if all the cartitem has rated or not and not equall to 0.0
      if (order.cart.items.any((element) => element.rating == 0.0)) {
        MySnackBar.showWarning(
          title: "Oh snap!",
          message: "Please rate all the products to continue.",
        );
        return;
      }

      // -- Validate The Form Key
      if (!formKey.currentState!.validate()) {
        return;
      }

      // -- Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are processing your information...",
        AppImages.loadingAnimation,
      );

      // -- Loop through the ProductIds and Fetch the Product and Add Review to it
      await addReviewToProduct(order);

      // -- Add Review To Order CartItems in Review String To tracking the Review
      updateOrderCartItemReview(order, order.id, order.cart.items);

      // -- Update Order Status
      orderController.selectedOrder.refresh();

      FullScreenLoader.stopLoading();

      MySnackBar.showSuccess(
        title: 'Success!',
        message: 'Your review has been submitted successfully.',
      );
    } catch (e) {
      FullScreenLoader.stopLoading();
      MySnackBar.showWarning(title: "Oh snap!", message: e.toString());
    }
  }

  // -- Loop through the ProductIds and Fetch the Product and Add Review to it
  Future<void> addReviewToProduct(OrderModel order) async {
    try {
      for (var item in order.cart.items) {
        final rating = item.rating;
        if (rating != null) {
          final product = await productRepo.fetchProductById(item.product.id);
          final productReviews = product.ratingReview ?? [];
          final review = createReviewJson(rating, order.id);
          productReviews.insert(0, review);
          final updatedReviews =
              productReviews.map((review) => review.toJson()).toList();
          final data = {"ratingReview": updatedReviews};
          await productRepo.updateSingleField(item.product.id, data);
          item.product.ratingReview = review;
        }
      }
    } catch (e) {
      MySnackBar.showWarning(title: "Oh snap!", message: e.toString());
    }
  }

  // -- Add Review To Order CartItems in Review String To tracking the Review
  void updateOrderCartItemReview(
    OrderModel order,
    String orderId,
    List<CartItemModel> items,
  ) async {
    try {
      final json = {"cart.items": items.map((e) => e.toJson()).toList()};
      json.log("Updated Order Cart Items : Review Controller");
      await OrderRepository.instance.updateSingleField(orderId, json);
    } catch (e) {
      MySnackBar.showWarning(title: "Oh snap!", message: e.toString());
    }
  }
}

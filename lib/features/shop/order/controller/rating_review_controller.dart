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

import '../../../../data/models/order_item_model.dart';

class RatingReviewController extends GetxController {
  static RatingReviewController get instance => Get.find();
  final productRepo = ProductRepositories.instance;
  final userController = UserController.instance;
  final orderController = OrderController.instance;

  // Variables for product review
  final reviewController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Variables for delivery partner review
  final driverReviewController = TextEditingController();
  GlobalKey<FormState> driverReviewFormKey = GlobalKey<FormState>();
  RxDouble driverRating = 0.0.obs;

  // -- Create Review Json (used internally)
  RatingReviewModel createReviewJson(dynamic rating, String orderId) {
    final user = userController.user.value;
    final ratings = RatingReviewModel(
      userId: user.id,
      userName: user.userName,
      userImage: user.profilePicture,
      orderId: orderId,
      review: reviewController.text.trim(),
      rating: rating.toString(),
      date: DateTime.now().toIso8601String(),
    );
    return ratings;
  }

  // Helper for creating review model from rating and orderId
  RatingReviewModel createReviewModel({
    required double rating,
    required String orderId,
  }) {
    return createReviewJson(rating, orderId);
  }

  // -- Loop through the ProductIds and Fetch the Product and Add Review to it
  Future<void> addReviewToProducts(List<OrderItemModel> orderItems, String orderId) async {
    try {
      for (final item in orderItems) {
        final rating = item.rating;
        if (rating > 0) {
          final product = await productRepo.fetchProductById(item.product.id);
          final List<RatingReviewModel> productReviews = product.ratingReview ?? [];

          final review = createReviewModel(rating: rating, orderId: orderId);
          productReviews.insert(0, review);

          final updatedReviews = productReviews.map((r) => r.toJson()).toList();

          await productRepo.updateSingleField(item.product.id, {
            "ratingReview": updatedReviews,
          });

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

  // You should implement updateOrderItemsReview similarly (not removing it)
  void updateOrderItemsReview(List<OrderItemModel> orderItems, String orderId, FormState? formState) {
    try {
      // Implement updating order items reviews in order document if needed
      // For example, update ratingReview on each product inside subOrders items
      // This is a stub, adapt according to your backend structure
      print('Updating order items review for order $orderId');
      // TODO: Implement backend update
    } catch (e) {
      MySnackBar.showWarning(title: "Oh snap!", message: e.toString());
    }
  }

  // Main postReviews function - updated to use List<OrderItemModel>
  Future<void> postReviews(List<OrderItemModel> orderItems, String orderId) async {
    try {
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      if (orderItems.any((item) => item.rating == 0.0)) {
        MySnackBar.showWarning(
          title: "Oh snap!",
          message: "Please rate all the products to continue.",
        );
        return;
      }

      if (!formKey.currentState!.validate()) {
        return;
      }

      FullScreenLoader.openLoadingDialog(
        "We are processing your information...",
        AppImages.loadingAnimation,
      );

      await addReviewToProducts(orderItems, orderId);

      updateOrderItemsReview(orderItems, orderId, formKey.currentState);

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

  // New: Post delivery partner review method
  Future<void> postDriverReview(OrderModel order) async {
    try {
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      if (driverRating.value == 0) {
        MySnackBar.showWarning(
          title: "Oh snap!",
          message: "Please rate the delivery partner to continue.",
        );
        return;
      }

      if (!driverReviewFormKey.currentState!.validate()) {
        return;
      }

      FullScreenLoader.openLoadingDialog(
        "Submitting your delivery partner review...",
        AppImages.loadingAnimation,
      );

      final user = userController.user.value;
      final newDriverReview = RatingReviewModel(
        userId: user.id,
        userName: user.userName,
        userImage: user.profilePicture,
        orderId: order.id,
        review: driverReviewController.text.trim(),
        rating: driverRating.value.toString(),
        date: DateTime.now().toIso8601String(),
      );

      // Update the order's driverReview field in backend
      await OrderRepository.instance.updateSingleField(order.id, {
        'driverReview': newDriverReview.toJson(),
      });

      // Update local model to reflect change immediately
     // order.driverReview = newDriverReview;
      orderController.selectedOrder.refresh();

      FullScreenLoader.stopLoading();

      MySnackBar.showSuccess(
        title: "Success!",
        message: "Your delivery partner review has been submitted successfully.",
      );

      // Clear form fields after submission
      driverReviewController.clear();
      driverRating.value = 0.0;
      driverReviewFormKey.currentState!.reset();
    } catch (e) {
      FullScreenLoader.stopLoading();
      MySnackBar.showWarning(title: "Oh snap!", message: e.toString());
    }
  }
}

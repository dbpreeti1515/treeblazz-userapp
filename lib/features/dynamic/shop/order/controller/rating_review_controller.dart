import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class RatingReviewController extends GetxController {
  static RatingReviewController get instance => Get.find();
  final productRepo = ProductRepositories.instance;
  final userController = UserController.instance;

  // Variables
  final reviewController = TextEditingController();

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
      // -- Check if all the cartitem has rated or not and not equall to 0.0
      if (order.cart.items.any((element) => element.rating == 0.0)) {
        MySnackBar.showWarning(
          title: "Oh snap!",
          message: "Please rate all the products to continue.",
        );
        return;
      }

      // -- Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are processing your information...",
        AppImages.loadingAnimation,
      );

      // -- Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      // -- Fetching the Ratings from CartItems
      final ratings = order.cart.items
          .map((e) => e.rating)
          .toList()
          .where((element) => element != null)
          .toList();

      // -- Fetching the ProductIds from CartItems
      final productIds = order.cart.items.map((e) => e.product.id).toList();

      // -- Loop through the ProductIds and Fetch the Product and Add Review to it
      for (int i = 0; i < productIds.length; i++) {
        // Fetcing Product
        final product = await productRepo.fetchProductById(productIds[i]);

        // Getting the past review of Product
        final productReviews = product.ratingReview;

        // Add new Review to Product
        final review = createReviewJson(ratings[i], order.id);
        productReviews!.insert(0, review);

        // Converting the List of Review List<Map<String, dynamic>>
        final updatedReviews =
            productReviews.map((review) => review.toJson()).toList();
        Map<String, dynamic> data = {"ratingReview": updatedReviews};

        // Update the Product with new Review in DB
        await productRepo.updateSingleField(productIds[i], data);
      }

      // -- Add Review To Order CartItems in Review String To tracking the Review
      updateOrderCartItemReview(order.id, order.cart.items);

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

  // -- Add Review To Order CartItems in Review String To tracking the Review
  void updateOrderCartItemReview(
    String orderId,
    List<CartItemModel> items,
  ) async {
    try {
      final json = {
        "cart.items": items.map((e) => e.toJson()).toList(),
      };
      await OrderRepository.instance.updateSingleField(orderId, json);
    } catch (e) {
      MySnackBar.showWarning(title: "Oh snap!", message: e.toString());
    }
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
//
// class ProductImageController extends GetxController {
//   static ProductImageController get instance => Get.find();
//
//   // -- Variables
//   RxString selectedProductImage = ''.obs;
//
//   final RxList<String> _images = <String>[].obs;
//
//   // -- Get All Images from product
//   List<String> getAllProductImages(NewProductModel product) {
//     // Use Set to add unique images only
//
//     // Load Thumbnail Image
//     _images.add(product.thumbnailImg);
//
//     // Assign Thumbnail Image to selectedProductImageI
//     selectedProductImage.value = product.thumbnailImg;
//
//     // Get all images from the Product MOdel if not null
//     if (product.imgs.isNotEmpty) {
//       _images.addAll(product.imgs.map((e) => e.toString()).toList());
//     }
//
//     _images.refresh();
//     // Return the list of images
//     return _images;
//   }
//
//   // -- Show Image Popup
//   void showLargedImage(String image) {
//     Get.to(
//       fullscreenDialog: true,
//       () => Dialog.fullscreen(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 0,
//                 vertical: 30,
//               ),
//               child: CachedNetworkImage(imageUrl: image),
//             ),
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: SizedBox(
//                 width: 140,
//                 child: CustomBorderButton(
//                   borderRadiuss: 12,
//                   vspacing: 12,
//                   borderColor: AppColor.greyColor.withOpacity(0.4),
//                   fontColor: AppColor.black,
//                   text: "Close",
//                   onTap: () => Get.back(),
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   // -- Set Selected Image
//   void setSelectedImage(String image) {
//     selectedProductImage.value = image;
//   }
// }
class ProductImageController extends GetxController {
  static ProductImageController get instance => Get.find();

  // -- Variables
  RxString selectedProductImage = ''.obs;
  final RxList<String> _images = <String>[].obs;

  // -- Get All Images from product
  List<String> getAllProductImages(NewProductModel product) {
    // If images are already loaded, just return the list.
    if (_images.isNotEmpty) {
      return _images;
    }

    // Load Thumbnail Image
    _images.add(product.thumbnailImg);

    // Assign Thumbnail Image to selectedProductImage
    selectedProductImage.value = product.thumbnailImg;

    // Get all images from the Product Model if not null
    if (product.imgs.isNotEmpty) {
      _images.addAll(product.imgs.map((e) => e.toString()).toList());
    }

    // We don't call _images.refresh() here as it's already added
    return _images;
  }

  // -- Show Image Popup
  void showLargedImage(String image) {
    Get.to(
      fullscreenDialog: true,
          () => Dialog.fullscreen(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 0,
                vertical: 30,
              ),
              child: CachedNetworkImage(imageUrl: image),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: 140,
                child: CustomBorderButton(
                  borderRadiuss: 12,
                  vspacing: 12,
                  borderColor: AppColor.greyColor.withOpacity(0.4),
                  fontColor: AppColor.black,
                  text: "Close",
                  onTap: () => Get.back(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // -- Set Selected Image
  void setSelectedImage(String image) {
    selectedProductImage.value = image;
  }
}

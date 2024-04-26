import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_image_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/comman/widgets/full_screen_image_viewer.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(ProductImageController());
    final productDetail = ProductController.instance.productDetail;
    final images = controller.getAllProductImages(productDetail);
    final centerImg = (width - width * 0.2 * images.length) / 2.6;
    return Stack(
      children: [
        // Main Large Image
        GestureDetector(
          onTap: () => Get.to(
              () => FullScreenImageView(images: images, currentIndex: 0)),
          //   controller.showLargedImage(controller.selectedProductImage.value),
          child: SizedBox(
            height: height * 0.4,
            child: Obx(
              () => Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.0),
                child: ClipRRect(
                  //  borderRadius: BorderRadius.circular(width * 0.04),
                  child: AppCacheImage(
                    width: width,
                    image: controller.selectedProductImage.value,
                    isNetworkImage: true,
                  ),
                ),
              ),
            ),
          ),
        ),
        // -- Image Silder
        Positioned(
          // left: centerImg,
          // right: centerImg,
          bottom: 15,
          child: SizedBox(
            height: 80,
            width: width,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemCount: images.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (_, index) => Obx(
                  () {
                    final imageSelected =
                        controller.selectedProductImage.value == images[index];
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: imageSelected
                              ? AppColor.redColor
                              : Colors.transparent,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: GestureDetector(
                        onTap: () => controller.setSelectedImage(images[index]),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: AppCacheImage(
                            width: imageSelected ? width * 0.25 : width * 0.2,
                            image: images[index],
                            isNetworkImage: true,
                            errorWidget: Icon(
                              Iconsax.image,
                              color: AppColor.redColor,
                              size: width * 0.08,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),

        Positioned(
            right: 10,
            top: 20,
            child: AppFavoriteIcon(productId: productDetail.id)),
        // -- AppBar
        // Padding(
        //   padding: EdgeInsets.symmetric(
        //     horizontal: width * 0.06,
        //     vertical: height * 0.025,
        //   ),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //       InkWell(
        //         onTap: () => Navigator.pop(context),
        //         child: Container(
        //           width: width * 0.09,
        //           height: height * 0.05,
        //           decoration: BoxDecoration(
        //             borderRadius: BorderRadius.circular(width * 0.01),
        //             color: AppColor.lightBlue,
        //           ),
        //           child: Icon(
        //             Icons.arrow_back_ios_new,
        //             color: AppColor.darkBlue,
        //             size: width / 22,
        //           ),
        //         ),
        //       ),
        //       AppFavoriteIcon(productId: productDetail.id),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class ProductCarsouleImgs extends StatelessWidget {
  final List images;
  const ProductCarsouleImgs({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return Stack(
      children: [
        Container(
          color: AppColor.redColor,
          child: CarouselSlider(
            carouselController: productController.carouselController,
            options: CarouselOptions(
              height: double.infinity,
              viewportFraction: 1,
              onPageChanged: productController.onPhotoChanged,
            ),
            items: images
                .map(
                  (e) => Builder(
                    builder: (context) => Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(e),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        // Showing images
        Obx(
          () => Positioned(
            bottom: 10,
            left: width * 0.38,
            child: Row(
              children: images
                  .asMap()
                  .entries
                  .map(
                    (e) => InkWell(
                      onTap: () => productController.onPhotoDotClicked(e.key),
                      child: images.length > 1
                          ? Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width:
                                  productController.currentProductPhotoIndex ==
                                          e.key
                                      ? 25
                                      : 6,
                              height:
                                  productController.currentProductPhotoIndex ==
                                          e.key
                                      ? 6
                                      : 6,
                              decoration: BoxDecoration(
                                borderRadius: productController
                                            .currentProductPhotoIndex ==
                                        e.key
                                    ? BorderRadius.circular(20)
                                    : null,
                                shape: productController
                                            .currentProductPhotoIndex ==
                                        e.key
                                    ? BoxShape.rectangle
                                    : BoxShape.circle,
                                color: Colors.red.withOpacity(
                                  productController.currentProductPhotoIndex ==
                                          e.key
                                      ? 0.9
                                      : 0.4,
                                ),
                              ),
                            )
                          : const SizedBox(),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}

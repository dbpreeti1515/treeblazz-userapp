import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tree_blazz_01/features/shop/home/controller/banner_controller.dart';
import 'package:tree_blazz_01/utils/comman/shimmer/app_shimmer_effect.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class HomePromoBanners extends StatelessWidget {
  const HomePromoBanners({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(BannerController());

    return Stack(
      children: [
        Obx(
          () {
            if (controller.isLoading.value) {
              return AppShimerEffect(
                width: width,
                height: height * 0.25,
                color: AppColor.greyColor.withOpacity(0.8),
              );
            } else if (controller.isNavigating.value) {
              return SizedBox(
                width: width,
                height: height * 0.25,
                child: const Center(
                  child: CircularProgressIndicator(color: AppColor.redColor),
                ),
              );
            }
            return CarouselSlider.builder(
              options: CarouselOptions(
                height: height * 0.25,
                aspectRatio: 16 / 9,
                initialPage: 0,
                reverse: false,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 1,
                enableInfiniteScroll: true,
                autoPlayInterval: const Duration(seconds: 6),
                onPageChanged: controller.onPageChange,
              ),
              itemCount: controller.banners.length,
              itemBuilder: (context, index, realIndex) {
                final bannerImg = controller.banners[index].imageUrl;
                return GestureDetector(
                  onTap: () => controller.navigateToTargetScreen(index),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.045),
                    child: AppCacheImage(
                      image: bannerImg,
                      isNetworkImage: bannerImg.isNotEmpty,
                      width: width,
                      fit: BoxFit.fill,
                    ),
                  ),
                );
              },
            );
          },
        ),

        //Dots indicator
        Positioned(
          bottom: height * 0.02,
          left: width * 0.06,
          child: buildIndicator(context),
        ),
      ],
    );
  }

  Widget buildIndicator(BuildContext context) {
    final size = MediaQuery.maybeOf(context)?.size ?? Size.zero;
    final height = size.height > 0 ? size.height : 1;
    final width = size.width > 0 ? size.width : 1;
    final controller = BannerController.instance;

    return Obx(
      () => controller.banners.isNotEmpty
          ? AnimatedSmoothIndicator(
              activeIndex: controller.activeIndex,
              count: controller.banners.length,
              effect: ExpandingDotsEffect(
                dotHeight: height * 0.007,
                dotWidth: width * 0.02,
                dotColor: Colors.grey,
                activeDotColor: Colors.white,
                spacing: width * 0.01,
              ),
            )
          : const SizedBox(), // Return an empty widget if no banners
    );
  }
}

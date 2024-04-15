import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tree_blazz_01/features/dynamic/shop/home/controller/banner_controller.dart';
import 'package:tree_blazz_01/utils/comman/shimmer/app_shimmer_effect.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_box_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class HomeCarouselImgs extends StatelessWidget {
  const HomeCarouselImgs({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(BannerController());
    // List<String> bannerImgs = [
    //   AppImages.sliderBanner,
    //   AppImages.sliderBanner,
    //   AppImages.sliderBanner,
    //   AppImages.sliderBanner,
    //   AppImages.sliderBanner,
    // ];
    return Stack(
      children: [
        Obx(
          () {
            if (controller.isLoading.value) {
              return AppShimerEffect(
                width: width,
                height: height * 0.25,
              );
            }
            return CarouselSlider.builder(
              options: CarouselOptions(
                height: height * 0.25,
                aspectRatio: 16 / 9,
                initialPage: 0,
                reverse: false,
                autoPlay: false,
                enlargeCenterPage: true,
                viewportFraction: 1,
                enableInfiniteScroll: false,
                autoPlayInterval: const Duration(seconds: 2),
                onPageChanged: controller.onPageChange,
              ),
              itemCount: controller.banners.length,
              itemBuilder: (context, index, realIndex) {
                // final bannerImg = bannerImgs[index];
                final bannerImg = controller.banners[index].imageUrl;
                return GestureDetector(
                  onTap: () => context
                      .pushNamedRoute(controller.banners[index].targetScreen),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.045),
                    child: AppCacheImage(
                      image: bannerImg,
                      isNetworkImage: true,
                      width: width,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(width * 0.045),
                  //     image: DecorationImage(
                  //       image: NetworkImage(bannerImg),
                  //       filterQuality: FilterQuality.high,
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),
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

  //Dot indicator
  Widget buildIndicator(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = BannerController.instance;
    return Obx(
      () => AnimatedSmoothIndicator(
        activeIndex: controller.activeIndex,
        count: controller.banners.length,
        effect: ExpandingDotsEffect(
          dotHeight: height * 0.007,
          dotWidth: width * 0.02,
          dotColor: Colors.grey,
          activeDotColor: Colors.white,
          spacing: width * 0.01,
        ),
      ),
    );
  }
}

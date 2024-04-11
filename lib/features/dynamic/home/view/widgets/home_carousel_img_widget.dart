import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class HomeCarouselImgs extends StatefulWidget {
  const HomeCarouselImgs({super.key});

  @override
  State<HomeCarouselImgs> createState() => _HomeCarouselImgsState();
}

class _HomeCarouselImgsState extends State<HomeCarouselImgs> {
  // Active index of dots
  int activeIndex = 0;

  List<String> bannerImgs = [
    AppImages.sliderBanner,
    AppImages.sliderBanner,
    AppImages.sliderBanner,
    AppImages.sliderBanner,
    AppImages.sliderBanner,
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        CarouselSlider.builder(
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
            onPageChanged: (index, reason) {
              setState(() {
                activeIndex = index;
              });
            },
          ),
          itemCount: bannerImgs.length,
          itemBuilder: (context, index, realIndex) {
            final bannerImg = bannerImgs[index];
            return buildImg(bannerImg, index);
          },
        ),
        //Dots indicator
        Positioned(
          bottom: height * 0.02,
          left: width * 0.06,
          child: buildIndicator(),
        ),
      ],
    );
  }

  //Carousle Container
  Widget buildImg(String bannerImg, int index) {
    final width = MediaQuery.sizeOf(context).width;

    return GestureDetector(
        onTap: () => context.pushNamedRoute('/productDetail'),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.045),
            image: DecorationImage(
              image: AssetImage(bannerImg),
              filterQuality: FilterQuality.high,
              fit: BoxFit.cover,
            ),
          ),
        ));
  }

  //Dot indicator
  Widget buildIndicator() {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return AnimatedSmoothIndicator(
      activeIndex: activeIndex,
      count: bannerImgs.length,
      effect: ExpandingDotsEffect(
        dotHeight: height * 0.007,
        dotWidth: width * 0.02,
        dotColor: Colors.grey,
        activeDotColor: Colors.white,
        spacing: width * 0.01,
      ),
    );
  }
}

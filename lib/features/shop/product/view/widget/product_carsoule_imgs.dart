// ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
// import 'package:tree_blazz_01/utils/comman/widgets/app_box_image.dart';
// import 'package:tree_blazz_01/utils/constant/app_colors.dart';

// class ProductCarsouleImgs extends StatelessWidget {
//   final List images;
//   const ProductCarsouleImgs({
//     super.key,
//     required this.images,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//     final productController = ProductController.instance;
//     return Stack(
//       children: [
//         CarouselSlider(
//           carouselController: productController.carouselController,
//           options: CarouselOptions(
//             height: double.infinity,
//             viewportFraction: 1,
//             onPageChanged: productController.onPhotoChanged,
//           ),
//           items: images
//               .map(
//                 (e) => Builder(
//                   builder: (context) => AppCacheImage(
//                     width: width,
//                     image: e,
//                     isNetworkImage: true,
//                   ),

//                   // Container(
//                   //   decoration: BoxDecoration(
//                   //     color: AppColor.black,
//                   //     image: DecorationImage(
//                   //       image: NetworkImage(e),
//                   //       fit: BoxFit.cover,
//                   //     ),
//                   //   ),
//                   // ),
//                 ),
//               )
//               .toList(),
//         ),

//         // Showing images
//         Obx(
//           () {
//             final index = productController.currentProductPhotoIndex;
//             return Positioned(
//               bottom: 10,
//               left: width * 0.38,
//               child: Row(
//                 children: images
//                     .asMap()
//                     .entries
//                     .map(
//                       (e) => InkWell(
//                         onTap: () => productController.onPhotoDotClicked(e.key),
//                         child: images.length > 1
//                             ? Container(
//                                 margin:
//                                     const EdgeInsets.symmetric(horizontal: 2),
//                                 width: index == e.key ? 25 : 6,
//                                 height: index == e.key ? 6 : 6,
//                                 decoration: BoxDecoration(
//                                   borderRadius: index == e.key
//                                       ? BorderRadius.circular(20)
//                                       : null,
//                                   shape: index == e.key
//                                       ? BoxShape.rectangle
//                                       : BoxShape.circle,
//                                   color: Colors.red.withValues(alpha :
//                                     index == e.key ? 0.9 : 0.4,
//                                   ),
//                                 ),
//                               )
//                             : const SizedBox(),
//                       ),
//                     )
//                     .toList(),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

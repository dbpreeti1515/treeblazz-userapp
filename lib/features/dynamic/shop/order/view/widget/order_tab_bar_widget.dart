import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

import '../../../../../../utils/constant/enum.dart';
import 'order_cards.dart';

// class OrderTabBar extends StatefulWidget {
//   const OrderTabBar({super.key});

//   @override
//   State<OrderTabBar> createState() => _OrderTabBarState();
// }

// class _OrderTabBarState extends State<OrderTabBar> {
//   int current = 0;
//   PageController pageController = PageController();

//   /// List of Tab Bar Item
//   List<String> items = ["History", "Upcoming"];

//   List<OrderStatus> orderStatus = [
//     OrderStatus.delivered,
//     OrderStatus.pending,
//     OrderStatus.cancelled,
//     OrderStatus.shipped,
//     OrderStatus.delivered,
//     OrderStatus.outOfDelivery,
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     final controller = OrderController.instance;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// Tab Bar
//         SizedBox(
//           width: double.infinity,
//           height: height * 0.08,
//           child: ListView.builder(
//             physics: const BouncingScrollPhysics(),
//             itemCount: items.length,
//             scrollDirection: Axis.horizontal,
//             itemBuilder: (_, index) {
//               return Column(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       setState(() => current = index);
//                       pageController.animateToPage(
//                         current,
//                         duration: const Duration(milliseconds: 200),
//                         curve: Curves.ease,
//                       );
//                     },
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 300),
//                       margin: EdgeInsets.all(width * 0.02),
//                       padding: EdgeInsets.symmetric(
//                         vertical: height * 0.016,
//                         horizontal: width * 0.135,
//                       ),
//                       decoration: BoxDecoration(
//                         color: current == index
//                             ? AppColor.black
//                             : AppColor.greyColor.withOpacity(0.5),
//                         borderRadius: BorderRadius.circular(width * 0.035),
//                       ),
//                       child: Center(
//                         child: MyTextSansPro(
//                           text: items[index],
//                           fontWeight: FontWeight.w600,
//                           color: current == index ? Colors.white : Colors.black,
//                           fontSize: width * 0.04,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//         SizedBox(height: height * 0.02),
//         const MyTextPoppines(
//           text: "29 Jan",
//           fontWeight: FontWeight.w600,
//           color: AppColor.greyColor,
//         ),
//         SizedBox(height: height * 0.01),

//         /// MAIN BODY
//         Expanded(
//           child: PageView.builder(
//             itemCount: items.length,
//             controller: pageController,
//             physics: const NeverScrollableScrollPhysics(),
//             itemBuilder: (context, index) {
//               return ListView.builder(
//                 itemCount: controller.orders.length,
//                 itemBuilder: (context, index) {
//                   return OrderCard(
//                     orderStatus: orderStatus[index],
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/search/controller/search_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

class SearchHeadline extends StatelessWidget {
  const SearchHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = SearchBarController.instance;
    return Obx(() {
      final prodcuts = controller.searchProducts;
      final store = controller.searchStores;
      if (prodcuts.isEmpty || store.isEmpty) {
        return Column(
          children: [
            SizedBox(height: height * 0.02),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.045,
                vertical: height * 0.015,
              ),
              decoration: BoxDecoration(
                color: AppColor.scaffoldBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: MyTextPoppines(
                text: AppText.searchHeading,
                fontSize: width * 0.026,
                fontWeight: FontWeight.w500,
                color: AppColor.black.withValues(alpha: 0.6),
                height: 1.55,
                maxLines: 4,
              ),
            ),
            SizedBox(height: height * 0.02),
          ],
        );
      } else {
        return const SizedBox();
      }
    });
  }
}

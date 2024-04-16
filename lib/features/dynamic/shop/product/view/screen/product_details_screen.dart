import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/widget/expanded_desc_widget.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/widget/product_detaile_images.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/widget/product_detailes_colunm.dart';
import 'package:tree_blazz_01/utils/comman/app_toastbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_box_image.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

import '../../../../../../utils/comman/my_button.dart';
import '../../../../../../utils/constant/app_colors.dart';
import '../widget/add_to_fav_button.dart';

class ProductDetailsScreen extends StatelessWidget {
  static const String routeName = '/productDetail';
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              // -- Product Images
              const ProductImageSlider(),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.03,
                  vertical: height * 0.02,
                ),
                child: Column(
                  children: [
                    const ProductDetaileColumn(
                      productId: 1,
                      avgRating: 4,
                    ),
                    SizedBox(height: height * 0.02),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: MyTextPoppines(
                        text: "Description",
                        fontSize: width * 0.05,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    const ExpandableTextWidget(
                      text: AppText.productDesc,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.062,
          vertical: height * 0.02,
        ),
        child: SizedBox(
          height: height * 0.075,
          child: CustomButton(
            text: "Add to Cart",
            onTap: () {
              ToastBar.show(context, "Product Successfully added to Card");
              Navigator.of(context).pop();
            },
            vspacing: height * 0.02,
            fontSize: width * 0.05,
          ),
        ),
      ),
    );
  }

  // Widget _buildAppBar(BuildContext context) {
  //   final height = MediaQuery.sizeOf(context).height;
  //   final width = MediaQuery.sizeOf(context).width;
  //   return SliverAppBar(
  //     expandedHeight: height * 0.4,
  //     backgroundColor: Colors.transparent,
  //     pinned: true,
  //     centerTitle: false,
  //     automaticallyImplyLeading: false,
  //     flexibleSpace: ProductCarsouleImgs(images: AppList.productsImg),
  //     title: _buildBackButton(context),
  //     actions: [
  //       const AddtoFavButton(),
  //       SizedBox(width: width * 0.04),
  //     ],
  //   );
  // }

  // Widget _buildBackButton(BuildContext context) {
  //   final height = MediaQuery.sizeOf(context).height;
  //   final width = MediaQuery.sizeOf(context).width;
  //   return InkWell(
  //     onTap: () => Navigator.pop(context),
  //     child: Container(
  //       width: width * 0.09,
  //       height: height * 0.05,
  //       decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(width * 0.01),
  //         color: AppColor.lightBlue,
  //       ),
  //       child: Icon(
  //         Icons.arrow_back_ios_new,
  //         color: AppColor.darkBlue,
  //         size: width / 22,
  //       ),
  //     ),
  //   );
  // }
}

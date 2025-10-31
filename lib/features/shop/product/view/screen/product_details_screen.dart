import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/product/view/widget/expanded_desc_widget.dart';
import 'package:tree_blazz_01/features/shop/product/view/widget/product_detaile_bottomBar.dart';
import 'package:tree_blazz_01/features/shop/product/view/widget/product_detaile_images.dart';
import 'package:tree_blazz_01/features/shop/product/view/widget/product_detailes_colunm.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class ProductDetailsScreen extends StatelessWidget {
  static const String routeName = '/productDetail';
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;
    return Scaffold(
      appBar: MyAppBar(
        text: "Product Details",
        onBack: () => Get.offAll(() => Get.back()),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    const ProductDetaileColumn(),
                    SizedBox(height: height * 0.02),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: MyTextPoppines(
                        text: "Description",
                        fontSize: width * 0.04,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    ExpandableTextWidget(
                      text: controller.productDetail.description,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: controller.productDetail.availableQuantity != 0
          ? SafeArea(child: ProductDetaileBottomBar(product: controller.productDetail))
          : SafeArea(
            child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.03,
                  vertical: height * 0.01,
                ),
                child: SizedBox(
                  height: height * 0.065,
                  child: CustomButton(
                    fontSize: width * 0.04,
                    text: 'OUT OF STOCK',
                    onTap: () {},
                  ),
                ),
              ),
          ),
    );
  }
}

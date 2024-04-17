import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/add_to_fav_button.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_box_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_text.dart';
import '../../../cart/view/widgets/add_to_cart_bottom_sheet.dart';

class ProductsCollectionProductCard extends StatelessWidget {
  final NewProductModel product;
  const ProductsCollectionProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return Container(
      width: width * 0.4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.01),
        color: AppColor.white,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.01,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () => productController.goToProductDetail(product),
                child: AppCacheImage(
                  width: width,
                  height: height * 0.14,
                  image: product.thumbnailImg,
                  isNetworkImage: true,
                ),
              ),
              Positioned(
                right: width * 0.002,
                child: AddtoFavButton(iconSize: width * 0.06),
              ),
            ],
          ),
          SizedBox(height: height * 0.006),
          SizedBox(
            width: width * 0.3,
            child: MyTextPoppines(
              text: product.name,
              fontSize: width * 0.038,
              fontWeight: FontWeight.w600,
              maxLines: 1,
            ),
          ),
          SizedBox(height: height * 0.006),
          MyTextPoppines(
            text: "THC : ${product.thcPercentage} %",
            fontSize: width * 0.027,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 136, 134, 134),
          ),
          SizedBox(height: height * 0.016),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyTextPoppines(
                text: "\$${product.price}",
                fontSize: width * 0.042,
                fontWeight: FontWeight.w600,
                color: AppColor.redColor,
              ),
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return AddToCartBottomSheet();
                    },
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.005),
                    color: AppColor.greyColor.withOpacity(0.25),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.007,
                    horizontal: width * 0.03,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.add_shopping_cart_rounded,
                        color: AppColor.redColor,
                        size: width * 0.04,
                      ),
                      SizedBox(width: width * 0.01),
                      MyTextPoppines(
                        text: "Add",
                        fontSize: width * 0.028,
                        fontWeight: FontWeight.w600,
                        color: AppColor.redColor,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

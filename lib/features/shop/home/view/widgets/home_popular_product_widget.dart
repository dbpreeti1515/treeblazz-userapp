import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/shop/cart/view/widgets/cart_product_card_widget.dart';
import 'package:tree_blazz_01/features/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/product/view/widget/product_collections_product_card_widget.dart';
import 'package:tree_blazz_01/utils/comman/product%20card/horizontal_product_card.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/loaders/shimmer/horizontal_product_card_shimmer.dart';

import '../../../../../utils/comman/my_text.dart';
import '../../../product/view/screen/products_collection_screen.dart';

class HomePopularProducts extends StatelessWidget {
  const HomePopularProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextSansPro(
              text: "Popular Products",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushScreen(
                  ProductsCollectionScreen(
                    categorieName: "Popular Products",
                    products: controller.popularProduct,
                  ),
                );
              },
              child: MyTextPoppines(
                text: "See All",
                fontSize: width * 0.03,
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.01),
        Obx(
          () {
            if (controller.isPopularProductLoading) {
              return ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return const HorizontalProductCardShimmer();
                },
              );
            } else if (controller.popularProduct.isEmpty) {
              return NoItemsFound(
                spacing: height * 0.02,
                imgSize: width * 0.2,
                spacingBWItems: height * 0.02,
                title: "No Featured Deals Found",
                subTitle: "",
                onTap: () => controller.fetchPopularProducts(),
              );
            } else {
              return ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.popularProduct.length,
                itemBuilder: (context, index) {
                  return HorizontalProductCard(
                    product: controller.popularProduct[index],
                  );
                },
              );
            }
          },
        )
      ],
    );
  }
}

class PopularProductsCard extends StatelessWidget {
  final NewProductModel product;
  const PopularProductsCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return GestureDetector(
      onTap: () => productController.goToProductDetail(product),
      child: Container(
        width: width * 0.65,
        margin: EdgeInsets.symmetric(
          vertical: height * 0.008,
          horizontal: width * 0.015,
        ),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.007,
          horizontal: width * 0.02,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.015),
          border: Border.all(
            width: 0.6,
            color: AppColor.greyColor.withOpacity(0.3),
          ),
          color: AppColor.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Product Img
            AppCacheImage(
              width: width * 0.28,
              height: height * 0.15,
              image: product.thumbnailImg,
              isNetworkImage: product.thumbnailImg.isNotEmpty,
              fit: BoxFit.contain,
            ),
            // SizedBox(
            //   width: width * 0.3,
            //   height: height * 0.15,
            //   child: Image.asset(img),
            // ),
            SizedBox(width: width * 0.025),
            // Product Deatails
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.01),
                  MyTextSansPro(
                    text: product.category.name,
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    color: AppColor.redColor,
                  ),
                  SizedBox(height: height * 0.006),
                  SizedBox(
                    width: width * 0.5,
                    height: height * 0.05,
                    child: MyTextSansPro(
                      text: product.name,
                      fontSize: width * 0.042,
                      fontWeight: FontWeight.w500,
                      maxLines: 2,
                    ),
                  ),
                  SizedBox(height: height * 0.012),
                  // Product Deatails -> Price/Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          product.price.toString().priceRow(width * 0.055),
                          SizedBox(width: width * 0.02),
                          // MyTextPoppines(
                          //   text: "20g",
                          //   fontSize: width * 0.03,
                          //   fontWeight: FontWeight.w600,
                          // ),
                          SizedBox(width: width * 0.02),
                          Text(
                            product.salePrice.toString(),
                            style: TextStyle(
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                              color: AppColor.greyColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: AppColor.golden,
                            size: width * 0.04,
                          ),
                          SizedBox(width: width * 0.01),
                          MyTextPoppines(
                            text: "5.0",
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(width: width * 0.03),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

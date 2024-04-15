import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/constant/appList.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import '../../../../../../data/models/products.dart';

class HomeFeaturedDeals extends StatelessWidget {
  const HomeFeaturedDeals({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextSansPro(
              text: "Featured Deals",
              fontSize: width * 0.052,
              fontWeight: FontWeight.w600,
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushScreen(
                  const ProductsCollectionScreen(
                    categorieName: "Flowers",
                    categorieImg: AppImages.organicCBDFlower,
                  ),
                );
              },
              child: MyTextPoppines(
                text: "See All",
                fontSize: width * 0.04,
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.020),
        SizedBox(
          width: width * 0.9,
          height: height * 0.33,
          child: ListView.builder(
            itemCount: AppList.products.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final product = AppList.products[index];
              return FeaturedDealsContainer(
                products: product,
                image: product.images[index],
              );
            },
          ),
        )
      ],
    );
  }
}

class FeaturedDealsContainer extends StatelessWidget {
  final Products products;
  final String image;
  const FeaturedDealsContainer({
    super.key,
    required this.products,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () => context.pushNamedRoute('/productDetail'),
      child: Container(
        width: width * 0.6,
        margin: EdgeInsets.only(right: width * 0.05),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.03,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.015),
          border: Border.all(color: AppColor.greyColor.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: width,
              height: height * 0.15,
              child: Image.asset(
                image,
                fit: BoxFit.fitHeight,
              ),
            ),
            SizedBox(height: height * 0.015),
            MyTextSansPro(
              text: Utils.getCategoryString(products.category),
              fontSize: width * 0.038,
              fontWeight: FontWeight.w500,
              color: AppColor.redColor,
            ),
            SizedBox(height: height * 0.008),
            SizedBox(
              width: width * 0.4,
              child: MyTextSansPro(
                text: products.description,
                fontSize: width * 0.042,
                fontWeight: FontWeight.w500,
                maxLines: 2,
              ),
            ),
            SizedBox(height: height * 0.008),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    products.price.toString().priceRow(width * 0.055),
                    SizedBox(width: width * 0.01),
                    MyTextPoppines(
                      text: "20g",
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(width: width * 0.02),
                    MyTextPoppines(
                      text: "300",
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w500,
                      color: AppColor.greyColor,
                      textDecoration: TextDecoration.lineThrough,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.star_fill,
                      color: AppColor.golden,
                      size: width * 0.035,
                    ),
                    SizedBox(width: width * 0.01),
                    MyTextPoppines(
                      text: products.rating.toString(),
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

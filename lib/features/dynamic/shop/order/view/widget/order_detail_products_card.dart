import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class OrderDetaileProductsList extends StatelessWidget {
  final List<CartItemModel> products;
  const OrderDetaileProductsList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: "Products",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.026),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return OrderDetailProductCard(
                cartItem: products[index],
              );
            },
          )
        ],
      ),
    );
  }
}

class OrderDetailProductCard extends StatelessWidget {
  final CartItemModel cartItem;
  const OrderDetailProductCard({
    super.key,
    required this.cartItem,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CartController.instance;
    return GestureDetector(
      onTap: () => controller.goToProductDetailePage(cartItem.product.id),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.006),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: AppColor.scaffoldBg,
        ),
        child: Row(
          children: [
            // Product Img
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * 0.02),
                bottomLeft: Radius.circular(width * 0.02),
              ),
              child: AppCacheImage(
                image: cartItem.product.thumbnailImg,
                height: height * 0.15,
                width: width * 0.32,
                isNetworkImage: true,
              ),
            ),
            SizedBox(width: width * 0.04),
            // Product Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.01),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width * 0.4,
                          child: MyTextPoppines(
                            text: cartItem.product.storeName,
                            fontSize: width * 0.036,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 136, 134, 134),
                            maxLines: 1,
                          ),
                        ),
                        Icon(
                          Iconsax.verify,
                          color: Colors.blue,
                          size: width * 0.035,
                        )
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    SizedBox(
                      width: width * 0.4,
                      height: height * 0.04,
                      child: MyTextPoppines(
                        text: cartItem.product.name,
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w500,
                        maxLines: 2,
                      ),
                    ),
                    SizedBox(height: height * 0.018),

                    // Product Details -> Price/Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            MyTextPoppines(
                              text: "Quantity : ",
                              fontSize: width * 0.035,
                              color: AppColor.redColor,
                              fontWeight: FontWeight.w600,
                            ),
                            MyTextPoppines(
                              text: cartItem.quantity.toString(),
                              fontSize: width * 0.035,
                              color: AppColor.redColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        MyTextPoppines(
                          text:
                              "\$${(cartItem.product.price).toStringAsFixed(1)}",
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(width: width * 0.04),
          ],
        ),
      ),
    );
  }
}

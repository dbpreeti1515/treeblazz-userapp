import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/view/widget/category_card_widget.dart';
import 'package:tree_blazz_01/features/dynamic/shop/home/view/widgets/home_categories.dart';
import 'package:tree_blazz_01/features/dynamic/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/features/dynamic/shop/search/widget/near_by_product_card.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../utils/constant/app_images.dart';
import '../../../../../utils/comman/my_text.dart';
import '../../product/view/screen/products_collection_screen.dart';

class SearchScreen extends StatelessWidget {
  static const String routeName = '/search';
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    TextEditingController controller = TextEditingController();
    List<String> categoriesName = [
      "Flowers",
      "Pre-rolls",
      "Edibles",
      "Cartridges",
      "Smoking",
      "Vaping",
      "Hemp CBD",
      "View All"
    ];
    List<String> images = [
      AppImages.organicCBDFlower,
      AppImages.preRolls,
      AppImages.edibles,
      AppImages.cartridges,
      AppImages.bong,
      AppImages.vap,
      AppImages.hempCBD,
      AppImages.preRolls,
    ];
    return Scaffold(
      appBar: const MyAppBar(text: "Product Near You"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchTextFeild(controller: controller),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextSansPro(
                    text: "Categories",
                    fontSize: width * 0.055,
                    fontWeight: FontWeight.w600,
                  ),
                  // MyTextPoppines(
                  //   text: "See All",
                  //   fontSize: width * 0.04,
                  // ),
                ],
              ),
              SizedBox(height: height * 0.025),
              SizedBox(
                width: width,
                height: height * 0.15,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  itemCount: categoriesName.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(left: width * 0.035),
                      child: CategoryCard(
                        categoriesName: categoriesName[index],
                        image: images[index],
                        onTap: () {
                          Navigator.of(context).pushScreen(
                            ProductsCollectionScreen(
                              categorieName: categoriesName[index],
                              //  categorieImg: images[index],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.015),
              MyTextSansPro(
                text: "Near By",
                fontSize: width * 0.065,
                fontWeight: FontWeight.w600,
                color: AppColor.darkBlue,
              ),
              SizedBox(height: height * 0.02),
              SizedBox(
                height: height * 0.435,
                child: ListView.builder(
                  itemCount: 4,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return const NearByProductCard();
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

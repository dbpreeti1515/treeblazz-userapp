import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/features/dynamic/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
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
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextSansPro(
              text: "Categories",
              fontSize: width * 0.052,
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
          height: height * 0.29,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 8,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: height * 0.01,
              childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              return CategoriesContainer(
                categoriesName: categoriesName[index],
                image: images[index],
                onTap: () {
                  Navigator.of(context).pushScreen(
                    ProductsCollectionScreen(
                      categorieName: categoriesName[index],
                      categorieImg: images[index],
                    ),
                  );
                },
              );
            },
          ),
        )
      ],
    );
  }
}

class CategoriesContainer extends StatelessWidget {
  final String categoriesName;
  final String image;
  final VoidCallback onTap;
  const CategoriesContainer(
      {super.key,
      required this.categoriesName,
      required this.image,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: width * 0.18,
            height: height * 0.095,
            padding: EdgeInsets.all(width * 0.03),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.02),
              border: Border.all(
                width: 0.1,
                color: AppColor.black.withOpacity(0.8),
              ),
            ),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: height * 0.01),
          MyTextSansPro(
            text: categoriesName,
            fontSize: width * 0.035,
            fontWeight: FontWeight.w700,
          )
        ],
      ),
    );
  }
}

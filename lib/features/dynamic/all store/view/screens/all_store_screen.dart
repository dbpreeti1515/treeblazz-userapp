import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class AllStoreScreen extends StatelessWidget {
  static const String routeName = '/allStore';
  const AllStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: width,
                height: height * 0.15,
                color: const Color.fromARGB(255, 241, 54, 76),
              ),
              Positioned(
                bottom: 20,
                right: 140,
                child: MyTextPoppines(
                  text: "All Store",
                  fontSize: width * 0.07,
                  color: AppColor.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Positioned(
                top: 35,
                right: 20,
                child: PopupMenuButton(
                  icon: Icon(
                    Icons.more_vert,
                    size: width * 0.06,
                    color: AppColor.white,
                  ),
                  itemBuilder: (BuildContext context) {
                    return <PopupMenuEntry>[
                      const PopupMenuItem(
                        value: 'filter',
                        child: Text('Filter Stores'),
                      ),
                      const PopupMenuItem(
                        value: 'distance',
                        child: Text('By Distance'),
                      ),
                      const PopupMenuItem(
                        value: 'rating',
                        child: Text('By Rating'),
                      ),
                    ];
                  },
                  onSelected: (value) {
                    if (value == 'filter') {
                      // Handle filter action here
                      // For example, show a dialog or navigate to a filter screen
                      // For now, let's just print a message
                      //print('Filter Stores');
                    }
                  },
                ),
              ),
              // Positioned(
              //   top: 35,
              //   right: 20,
              //   child: Icon(
              //     Icons.more_vert,
              //     size: width * 0.06,
              //     color: AppColor.white,
              //   ),
              // ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 5,
              itemBuilder: (context, index) {
                return const StoreCard();
              },
            ),
          )
        ],
      ),
    );
  }
}

class StoreCard extends StatelessWidget {
  const StoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: height * 0.02,
        horizontal: width * 0.05,
      ),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.02,
        horizontal: width * 0.015,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.03),
        color: AppColor.scaffoldBg,
        boxShadow: [
          BoxShadow(
            offset: const Offset(5, 5),
            blurRadius: 10,
            spreadRadius: 3,
            color: AppColor.black.withOpacity(0.09),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: width * 0.3,
            height: height * 0.14,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.02),
              color: AppColor.white,
              image: const DecorationImage(
                image: AssetImage(AppImages.organicCBDFlower),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: width * 0.03),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: width * 0.45,
                child: MyTextPoppines(
                  text: "Madbrain Vegetable Store",
                  color: AppColor.black,
                  fontSize: width * 0.036,
                  maxLines: 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: height * 0.012),
              SizedBox(
                width: width * 0.4,
                child: MyTextPoppines(
                  text:
                      "338, 339, Sarvodaya Comm Centre, Salapose Road, Salapase Road",
                  color: AppColor.black,
                  fontSize: width * 0.03,
                  maxLines: 2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: height * 0.012),
              RatingBar.builder(
                initialRating: 4.5,
                minRating: 1,
                itemSize: width * 0.04,
                unratedColor: Colors.grey,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemPadding: EdgeInsets.symmetric(horizontal: width * 0.001),
                itemBuilder: (context, _) => const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                onRatingUpdate: (rating) {},
              ),
            ],
          ),
          InkWell(
            onTap: () => context.pushNamedRoute("/store"),
            child: Icon(
              CupertinoIcons.chevron_right,
              size: width * 0.06,
            ),
          ),
        ],
      ),
    );
  }
}

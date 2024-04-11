import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../../../../../utils/comman/my_text.dart';
import '../widgets/store_rating_bar.dart';
import '../widgets/store_tabbar_widget.dart';

class StoreScreen extends StatelessWidget {
  static const String routeName = '/store';

  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Store Deatils"),
      body: Column(
        children: [
          SizedBox(height: height * 0.02),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: width * 0.04),
              CircleAvatar(
                radius: width * 0.08,
                backgroundImage: const AssetImage("assets/img/man.png"),
              ),
              SizedBox(width: width * 0.06),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextPoppines(
                    text: "Madbrains Veg Store",
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: height * 0.008),
                  BuildRatingBar(
                    ratingVal: 4,
                    title: "5 Rating",
                    onRatingUpdate: (val) {},
                  )
                ],
              )
            ],
          ),
          SizedBox(height: height * 0.03),
          Expanded(
            child: Container(
              color: const Color.fromARGB(255, 240, 243, 248),
              child: const StoreTabBar(),
            ),
          )
        ],
      ),
    );
  }
}

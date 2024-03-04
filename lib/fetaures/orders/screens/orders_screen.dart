import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';

import '../widget/order_tab_bar_widget.dart';

class OrdersScreen extends StatelessWidget {
  static const String routeName = '/orders';
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Orders"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.045,
        ),
        child: const Column(
          children: [
            Expanded(
              child: OrderTabBar(),
            )
          ],
        ),
      ),
    );
  }
}

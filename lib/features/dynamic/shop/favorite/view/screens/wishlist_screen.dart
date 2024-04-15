import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/favorite_item_card.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

class FavoritesScreen extends StatelessWidget {
  static const String routeName = '/favorite';
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Favorites"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.045),
        child: Column(
          children: [
            Expanded(child: ListView.builder(
              itemBuilder: (context, index) {
                return const FavoriteItemCard();
              },
            ))
          ],
        ),
      ),
    );
  }
}

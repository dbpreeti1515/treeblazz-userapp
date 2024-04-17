import 'package:flutter/cupertino.dart';

import '../../../../../../utils/constant/app_colors.dart';

class AddtoFavButton extends StatefulWidget {
  final double? iconSize;
  final bool? isWishListed;
  const AddtoFavButton({super.key, this.iconSize, this.isWishListed});

  @override
  State<AddtoFavButton> createState() => _AddtoFavButtonState();
}

class _AddtoFavButtonState extends State<AddtoFavButton> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = widget.isWishListed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () {
        setState(() {
          isFav = !isFav;
        });
      },
      child: Icon(
        isFav ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
        size: widget.iconSize ?? width * 0.08,
        color: isFav ? AppColor.redColor : AppColor.black,
      ),
    );
  }
}

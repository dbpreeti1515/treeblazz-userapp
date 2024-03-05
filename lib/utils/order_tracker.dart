import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class OrderTracker extends StatefulWidget {
  ///This variable is used to set status of order, this get only enum which is already in a package below example present.
  /// Status.order
  final Status? status;

  /// This variable is used to get list of order sub title and date to show present status of product.
  final List<TextDto>? orderTitleAndDateList;

  /// This variable is used to get list of shipped sub title and date to show present status of product.
  final List<TextDto>? shippedTitleAndDateList;

  /// This variable is used to get list of outOfDelivery sub title and date to show present status of product.
  final List<TextDto>? outOfDeliveryTitleAndDateList;

  /// This variable is used to get list of delivered sub title and date to show present status of product.
  final List<TextDto>? deliveredTitleAndDateList;

  /// This variable is used to change color of active animation border.
  final Color? activeColor;

  /// This variable is used to change color of inactive animation border.
  final Color? inActiveColor;

  /// This variable is used to change style of heading title text.
  final TextStyle? headingTitleStyle;

  /// This variable is used to change style of heading date text.
  final TextStyle? headingDateTextStyle;

  /// This variable is used to change style of sub title text.
  final TextStyle? subTitleTextStyle;

  /// This variable is used to change style of sub date text.
  final TextStyle? subDateTextStyle;

  const OrderTracker(
      {Key? key,
      required this.status,
      this.orderTitleAndDateList,
      this.shippedTitleAndDateList,
      this.outOfDeliveryTitleAndDateList,
      this.deliveredTitleAndDateList,
      this.activeColor,
      this.inActiveColor,
      this.headingTitleStyle,
      this.headingDateTextStyle,
      this.subTitleTextStyle,
      this.subDateTextStyle})
      : super(key: key);

  @override
  State<OrderTracker> createState() => _OrderTrackerState();
}

class _OrderTrackerState extends State<OrderTracker>
    with TickerProviderStateMixin {
  ///This is first animation progress bar controller.
  AnimationController? controller;

  ///This is second animation progress bar controller.
  AnimationController? controller2;

  ///This is third animation progress bar controller.
  AnimationController? controller3;

  ///This is conditional variable.
  bool isFirst = false;
  bool isSecond = false;
  bool isThird = false;

  @override
  void initState() {
    if (widget.status?.name == Status.order.name) {
      ///initialize first controller
      controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
          if (controller?.value != null && controller!.value > 0.99) {
            controller?.stop();
          }
          setState(() {});
        });
    } else if (widget.status?.name == Status.shipped.name) {
      ///initialize first controller
      controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
          if (controller?.value != null && controller!.value > 0.99) {
            controller?.stop();
            controller2?.stop();
            isFirst = true;
            controller2?.forward(from: 0.0);
          }
          setState(() {});
        });

      ///initialize second controller
      controller2 = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
          if (controller2?.value != null && controller2!.value > 0.99) {
            controller2?.stop();
            controller3?.stop();
            isSecond = true;
            controller3?.forward(from: 0.0);
          }
          setState(() {});
        });
    } else if (widget.status?.name == Status.outOfDelivery.name ||
        widget.status?.name == Status.delivered.name) {
      ///initialize first controller
      controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
          if (controller?.value != null && controller!.value > 0.99) {
            controller?.stop();
            controller2?.stop();
            controller3?.stop();
            isFirst = true;
            controller2?.forward(from: 0.0);
          }
          setState(() {});
        });

      ///initialize second controller
      controller2 = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
          if (controller2?.value != null && controller2!.value > 0.99) {
            controller2?.stop();
            controller3?.stop();
            isSecond = true;
            controller3?.forward(from: 0.0);
          }
          setState(() {});
        });

      ///initialize third controller
      controller3 = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
          if (controller3?.value != null && controller3!.value > 0.99) {
            controller3?.stop();
            isThird = true;
          }
          setState(() {});
        });
    }

    controller?.repeat(reverse: false);
    controller2?.repeat(reverse: false);
    controller3?.repeat(reverse: false);
    super.initState();
  }

  @override
  void dispose() {
    controller!.dispose();
    controller2!.dispose();
    controller3!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Order Placed
        OrderTrackerCard(
          title: "Order Confirmed",
          isOrder: true,
          status: widget.status,
          controller: controller,
          activeColor: widget.activeColor,
          isCompleted: isFirst,
          itemTitleAndDateList: widget.orderTitleAndDateList,
        ),
        // Order Shipped
        OrderTrackerCard(
          title: "Shipped",
          status: widget.status,
          controller: controller2,
          activeColor: widget.activeColor,
          isCompleted: isSecond,
          itemTitleAndDateList: widget.shippedTitleAndDateList,
        ),
        // Out for delivery
        OrderTrackerCard(
          title: "Delivery in Progress",
          status: widget.status,
          controller: controller3,
          activeColor: widget.activeColor,
          isCompleted: isThird,
          itemTitleAndDateList: widget.outOfDeliveryTitleAndDateList,
        ),
        // Order is Delivered
        OrderTrackerCard(
          title: "Delivered",
          status: widget.status,
          activeColor: widget.activeColor,
          itemTitleAndDateList: widget.deliveredTitleAndDateList,
        ),
        // Rate Us
        OrderTrackerCard(
          title: "Rate Us",
          status: widget.status,
          activeColor: widget.inActiveColor,
          itemTitleAndDateList: [
            TextDto("Help us to improve our services by rating"),
          ],
          isRateUs: true,
        ),
      ],
    );
  }
}

class OrderTrackerCard extends StatefulWidget {
  final Status? status;
  final bool? isCompleted;
  final bool? isOrder;
  final String title;
  final List<TextDto>? itemTitleAndDateList;
  final Color? activeColor;
  final AnimationController? controller;
  final bool? isRateUs;
  const OrderTrackerCard({
    super.key,
    this.itemTitleAndDateList,
    this.activeColor,
    this.controller,
    required this.title,
    this.isRateUs,
    this.status,
    this.isCompleted,
    this.isOrder,
  });

  @override
  State<OrderTrackerCard> createState() => _OrderTrackerCardState();
}

class _OrderTrackerCardState extends State<OrderTrackerCard> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    Color getContainerColor() {
      Color? contianerColor = widget.isOrder ?? false
          ? widget.activeColor
          : (widget.status?.name == Status.shipped.name ||
                      widget.status?.name == Status.outOfDelivery.name ||
                      widget.status?.name == Status.delivered.name) &&
                  (widget.isCompleted == true ||
                      widget.status?.name == Status.delivered.name)
              ? widget.activeColor ?? Colors.green
              : Colors.grey[300];
      return contianerColor!;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(width * 0.027),
              decoration: BoxDecoration(
                color: getContainerColor(),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(CupertinoIcons.check_mark.codePoint),
                  style: TextStyle(
                    inherit: false,
                    color: AppColor.white,
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.bold,
                    fontFamily: CupertinoIcons.check_mark.fontFamily,
                    package: CupertinoIcons.check_mark.fontPackage,
                  ),
                ),
              ),
            ),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextPoppines(
                  text: widget.title,
                  fontSize: width * 0.033,
                  fontWeight: FontWeight.w500,
                ),
                MyTextSansPro(
                  text: widget.itemTitleAndDateList?.first.title ?? "",
                  fontSize: width * 0.033,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black.withOpacity(0.5),
                ),
              ],
            ),
          ],
        ),
        // Progress line
        widget.isRateUs ?? false
            ? const SizedBox()
            : Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: width * 0.036),
                    child: SizedBox(
                      width: width * 0.005,
                      height: widget.itemTitleAndDateList != null &&
                              widget.itemTitleAndDateList!.isNotEmpty
                          ? widget.itemTitleAndDateList!.length * 35
                          : 60,
                      child: RotatedBox(
                        quarterTurns: 1,
                        child: LinearProgressIndicator(
                          value: widget.controller?.value ?? 0.0,
                          backgroundColor: AppColor.greyColor.withOpacity(0.8),
                          color: widget.activeColor ?? Colors.green,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ],
    );
  }
}

class TextDto {
  String? title;

  TextDto(this.title);
}

enum Status { order, shipped, outOfDelivery, delivered, rate }

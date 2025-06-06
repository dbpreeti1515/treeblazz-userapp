import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/sub_order_model.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/screens/edit_profile_screen.dart';
import 'package:tree_blazz_01/features/shop/order/controller/cancle_order_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/popups/warning_popup.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class CancelOrderScreen extends StatelessWidget {
  final SubOrderModel subOrder;
  final String? orderId;
  static const String routeName = '/cancleOrder';

  const CancelOrderScreen({super.key, required this.subOrder, this.orderId});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(CancellationOrderController());
    return Scaffold(
      appBar: MyAppBar(text: subOrder.id.substring(0, 10)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.045,
            vertical: height * 0.005,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileMenu(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: subOrder.id));
                  MySnackBar.customToast(message: "Order Id Copied");
                },
                title: "Order Id",
                value: subOrder.id.substring(0, 10),
                icon: Iconsax.copy_copy,
              ),
              // ProfileMenu(
              //   onTap: () {},
              //   title: "Ordered At",
              //   value: Utils.formatDateTime(order.placedAt),
              //   icon: Iconsax.calendar_copy,
              // ),
              SizedBox(height: height * 0.02),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.045,
                  vertical: height * 0.015,
                ),
                decoration: BoxDecoration(
                  color: AppColor.scaffoldBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: MyTextPoppines(
                  text:
                      "You can cancel your order within 24 hours of placing it. After 24 hours, you can only cancel the order if the store has not started preparing it. Once the store starts preparing the order, you cannot cancel it. ",
                  fontSize: width * 0.026,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black.withOpacity(0.6),
                  height: 1.55,
                  maxLines: 4,
                ),
              ),
              SizedBox(height: height * 0.03),
              // SizedBox(height: height * 0.02),
              // MyTextPoppines(
              //   text:
              //       "You can cancel your order within 24 hours of placing it. After 24 hours, you can only cancel the order if the store has not started preparing it. Once the store starts preparing the order, you cannot cancel it.",
              //   fontSize: width * 0.026,
              //   fontWeight: FontWeight.w500,
              //   color: AppColor.greyColor,
              //   height: 1.55,
              //   maxLines: 4,
              // ),
              MyTextPoppines(
                text: "Why do you want to cancel this order?",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w600,
                color: AppColor.black,
              ),
              SizedBox(height: height * 0.01),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List<Widget>.generate(
                  controller.cancellationReasons.length,
                  (index) {
                    return Obx(
                      () => Column(
                        children: [
                          RadioListTile<int>(
                            contentPadding: EdgeInsets.zero,
                            title: MyTextPoppines(
                              text: controller.cancellationReasons[index],
                              fontSize: width * 0.032,
                              fontWeight: FontWeight.w600,
                              color: AppColor.greyColor,
                            ),
                            splashRadius: 0,
                            value: index,
                            groupValue: controller.selectedReasonIndex.value,
                            onChanged: (int? value) {
                              controller.selectReason(value!);
                            },
                            activeColor: AppColor.redColor,
                          ),
                          const Divider(),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.03),
              // CustomButton(
              //   text: "Cancle Order",
              //   fontSize: width * 0.04,
              //   borderRadiuss: 0,
              //   onTap: () => showDialog(
              //     context: context,
              //     builder: (BuildContext context) {
              //       return WarningPopup(
              //         title: "Cancel Order",
              //         message: "Are you sure you want to cancel this order?",
              //         onConfirm: () => controller.cancelOrder(order),
              //       );
              //     },
              //   ),
              // ),
              // SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child:

        Container(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.045,
                  vertical: height * 0.01,
                ),
                child: CustomButton(
                  text: "Cancel Order",
                  fontSize: width * 0.04,
                  borderRadiuss: 10,
                  onTap: () => showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return WarningPopup(
                        title: "Cancel Order",
                        message: "Are you sure you want to cancel this order?",
                        onConfirm: () => controller.cancelSubOrder(orderId,  subOrder),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

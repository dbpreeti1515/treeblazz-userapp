import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_notification_model.dart';
import 'package:tree_blazz_01/features/shop/notification/controller/notification_controller.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/track_order_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../../../../utils/constant/app_colors.dart';
import '../../../../utils/constant/app_images.dart';
import '../../../../utils/comman/my_text.dart';

class NotificationScreen extends StatelessWidget {
  static const String routeName = '/notification';
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(NotificationController());

    return Scaffold(
      appBar: const MyAppBar(text: "Notifications"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.045),
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator(color: AppColor.redColor));
                }

                if (controller.notifications.isEmpty) {
                  return Center(
                    child: MyTextPoppines(
                      text: "No notifications yet.",
                      fontSize: width * 0.04,
                      color: AppColor.greyColor,
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.notifications.length,
                  itemBuilder: (context, index) {
                    final notification = controller.notifications[index];
                    return GestureDetector(
                      onTap: () {
                        if (!notification.read) {
                          controller.markAsRead(notification.id, index);
                        }
                        if (notification.orderId.isNotEmpty) {
                          Get.to(() => TrackOrderScreen(orderId: notification.orderId));
                        }
                      },
                      child: NotificationsCard(notification: notification),
                    );
                  },
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}

class NotificationsCard extends StatelessWidget {
  final OrderNotificationModel notification;
  const NotificationsCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    
    final date = notification.createdAt.toDate();
    final timeString = TimeOfDay.fromDateTime(date).format(context);

    // Provide a fallback text message
    final displayText = notification.text.isNotEmpty 
      ? notification.text 
      : (notification.data.status.isNotEmpty 
          ? "Order ${notification.orderId.length > 5 ? notification.orderId.substring(0, 5) : notification.orderId} status: ${notification.data.status}"
          : "You have a new notification");

    return Container(
      margin: EdgeInsets.symmetric(
        vertical: height * 0.01,
      ),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.014,
        horizontal: width * 0.03,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.03),
        border: Border.all(
          color: notification.read ? AppColor.lightPink : AppColor.redColor,
        ),
        color: notification.read ? Colors.white : AppColor.lightPink.withValues(alpha: 0.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MyTextPoppines(
            text: timeString,
            fontSize: width * 0.028,
            fontWeight: notification.read ? FontWeight.w500 : FontWeight.w700,
            color: AppColor.black,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Product Img
              Container(
                width: width * 0.19,
                height: height * 0.075,
                decoration: BoxDecoration(
                  color: AppColor.black,
                  borderRadius: BorderRadius.circular(width * .02),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(width * .02),
                  child: notification.orderImage.isNotEmpty 
                    ? Image.network(
                        notification.orderImage,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Image.asset(AppImages.organicCBDFlower, fit: BoxFit.cover),
                      )
                    : Image.asset(AppImages.organicCBDFlower, fit: BoxFit.cover),
                ),
              ),
              SizedBox(width: width * 0.04),
              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MyTextPoppines(
                      text: "Update",
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w600,
                      color: AppColor.redColor,
                    ),
                    SizedBox(height: height * 0.003),
                    MyTextPoppines(
                      text: displayText,
                      fontSize: width * 0.028,
                      fontWeight: notification.read ? FontWeight.w500 : FontWeight.w700,
                      maxLines: 2,
                      color: AppColor.black,
                    ),
                    SizedBox(height: height * 0.018),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

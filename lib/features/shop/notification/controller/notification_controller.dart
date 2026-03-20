import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_notification_model.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  RxList<OrderNotificationModel> notifications = <OrderNotificationModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      final uid = AuthRepository.instance.authUser?.uid;

      if (uid == null) {
        isLoading.value = false;
        return;
      }

      final snapshot = await _db
          .collection('UserNotification')
          .where('recipientId', isEqualTo: uid)
          .get();

      final fetchedNotifications = snapshot.docs
          .map((doc) => OrderNotificationModel.fromSnapshot(doc))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      notifications.assignAll(fetchedNotifications);
    } catch (e) {
      print('Error fetching notifications: $e');
      MySnackBar.showError(title: 'Error', message: 'Unable to fetch notifications');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAsRead(String notificationId, int index) async {
    try {
      if (notificationId.isEmpty) return;

      // Update Firestore
      await _db.collection('UserNotification').doc(notificationId).update({'read': true});

      // Update Local State
      notifications[index].read = true;
      notifications.refresh();
    } catch (e) {
      print('Error marking notification as read: $e');
    }
  }
}

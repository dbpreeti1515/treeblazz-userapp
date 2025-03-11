import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/features/shop/support/repositories/support_repo.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/utils.dart';
import 'package:uuid/uuid.dart';

class SupportController extends GetxController {
  static SuperController get instance => Get.find();

  // -- Variables
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final user = UserController.instance.user.value;

  // -- clear controllers
  void clearControllers() {
    nameController.clear();
    emailController.clear();
    messageController.clear();
  }

  // -- Summit Query
  Future<void> submitQuery(BuildContext context) async {
    try {
      if (!formKey.currentState!.validate()) return;
      context.loaderOverlay.show();
      final uniqueId = const Uuid().v4();
      final body = {
        "id": uniqueId,
        "userId": user.id,
        "name": nameController.text.trim(),
        "email": emailController.text.trim(),
        "message": messageController.text.trim(),
      };
      await SupportRepo().sendSupportQuery(body);
      clearControllers();
      Navigator.of(context).pop();
      MySnackBar.showSnackbar(
        context: context,
        title: 'Success',
        message: 'Your query has been submitted successfully.',
        type: SnackbarType.success,
      );
    } catch (error, stackTrace) {
      MySnackBar.showSnackbar(
        context: context,
        title: 'Oh snap!',
        message: error.toString(),
        type: SnackbarType.error,
      );
      Utils.onErrorHandler(error, stackTrace);
    } finally {
      context.loaderOverlay.hide();
    }
  }
}

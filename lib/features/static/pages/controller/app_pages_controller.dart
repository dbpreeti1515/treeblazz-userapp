import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:tree_blazz_01/features/static/pages/repositories/app_pages_repo.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class AppPagesController extends GetxController {
  static AppPagesController get instance => Get.find();

  // -- Variables
  RxString tnc = ''.obs;
  RxString privacyPolicy = ''.obs;
  RxBool isPrivacyPolicyLoading = false.obs;
  RxBool isTncLoading = false.obs;
  RxString tncError = ''.obs;
  RxString privacyPolicyError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTnc();
    fetchPrivacyPolicy();
  }

  // -- Functions
  Future<void> fetchTnc() async {
    try {
      isTncLoading.value = true;
      final tncData = await AppPagesRepo().fetchTnc();
      tnc.value = tncData.content;
    } catch (error, stackTrace) {
      MySnackBar.showSnackbar(
        context: Get.context!,
        title: 'Oh snap!',
        message: error.toString(),
        type: SnackbarType.error,
      );
      tncError.value = error.toString();
      Utils.onErrorHandler(error, stackTrace);
    } finally {
      isTncLoading.value = false;
    }
  }

  Future<void> fetchPrivacyPolicy() async {
    try {
      isPrivacyPolicyLoading.value = true;
      final privacyPolicyData = await AppPagesRepo().fetchPrivacyPolicy();
      privacyPolicy.value = privacyPolicyData.content;
    } catch (error, stackTrace) {
      MySnackBar.showSnackbar(
        context: Get.context!,
        title: 'Oh snap!',
        message: error.toString(),
        type: SnackbarType.error,
      );
      privacyPolicyError.value = error.toString();
      Utils.onErrorHandler(error, stackTrace);
    } finally {
      isPrivacyPolicyLoading.value = false;
    }
  }
}

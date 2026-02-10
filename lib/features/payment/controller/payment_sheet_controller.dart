import 'package:get/get.dart';

import '../../../utils/constant/app_images.dart';

class PaymentSheetController extends GetxController{
  RxBool isPayByBankSelected = false.obs;
  RxBool isLoading = false.obs;

  void selectPayByBank() {
    isPayByBankSelected.value = true;
  }

  void resetSelection() {
    isPayByBankSelected.value = false;
  }
    List<String> bankLogos = [
    AppImages.bankOfAmericaLogo,
    AppImages.capitalOneBank,
    AppImages.chaseLogoBank,
    AppImages.wellsFargoBnak,
  ];
}
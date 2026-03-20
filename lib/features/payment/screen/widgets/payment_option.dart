import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/constant/app_images.dart';
import '../../controller/aeropay_controller.dart';
import '../../controller/payment_sheet_controller.dart';
import 'bank_logo.dart';

class BankMethodTile extends StatelessWidget {
  BankMethodTile({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  final PaymentSheetController _paymentSheetController =
      Get.put(PaymentSheetController());

  @override
  Widget build(BuildContext context) {
    final AeropayController controller = Get.find<AeropayController>();
    final Size size = MediaQuery.sizeOf(context);

    return Obx(() {
      //final bool isSelected = controller.selectedIndex.value == index;

      return Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashColor: Colors.blueAccent.withAlpha(160),
          highlightColor: Colors.blueAccent.withAlpha(150),
          child: Container(
            padding: EdgeInsets.only(
              top:
              size.height * 0.022,
             bottom:  size.height * 0.022,
             right: size.width * 0.002,
             // horizontal: size.width * 0.005,
            ),
            decoration: BoxDecoration(
              color: _paymentSheetController.isPayByBankSelected.value
                  ? Colors.blue.shade50
                  : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _paymentSheetController.isPayByBankSelected.value
                    ? Colors.blueAccent
                    : Colors.black54,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: size.width * 0.03),
                _buildTextSection(size),
                _buildBankLogos(size),
                _buildSelectionIcon(
                    _paymentSheetController.isPayByBankSelected.value, size),
              ],
            ),
          ),
        ),
      );
    });
  }

  // ----------------------------
  // Text Section
  // ----------------------------
  Widget _buildTextSection(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Pay by Bank',
          style: TextStyle(
            fontSize: size.width * 0.046,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              'via ',
              style: TextStyle(
                fontSize: size.width * 0.036,
                fontWeight: FontWeight.w600,
                color: Colors.black.withAlpha(200),
              ),
            ),
            Image.asset(
              AppImages.aeropayLogo,
              height: size.height * 0.025,
            ),
            Text(
              'aeropay',
              style: TextStyle(
                fontSize: size.width * 0.041,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ----------------------------
  // Bank Logos Section
  // ----------------------------
  Widget _buildBankLogos(Size size) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Row(
        children: [
          ..._paymentSheetController.bankLogos.map(
            (logo) => Padding(
              padding: EdgeInsets.only(
                right: size.width * 0.02,
                top: size.height * 0.025,
              ),
              child: BankLogo(url: logo),
            ),
          ),
          _buildMoreIndicator(size),
        ],
      ),
    );
  }

  // Selection Icon
  // ----------------------------
  Widget _buildSelectionIcon(bool isSelected, Size size) {
    return Padding(
      padding: EdgeInsets.only(bottom: size.height * 0.05),
      child: Icon(
        isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
        color: isSelected ? Colors.blueAccent : Colors.grey,
      ),
    );
  }

  Widget _buildMoreIndicator(Size size) {
    return Container(
      height: 30,
      width: 30,
      margin: EdgeInsets.only(top: size.height * 0.025),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      alignment: Alignment.center,
      child: const Text(
        '•••',
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
          height: 1.1,
        ),
      ),
    );
  }
}

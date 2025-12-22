import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/authentication/view/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';
import '../../../../data/models/bank_account_details_model.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_images.dart';
import '../../controller/aeropay_controller.dart';
import '../../controller/payment_handle_controller.dart';

class BankAccountSelectionDialog extends StatelessWidget {
  final List<BankAccountModelDetails> bankAccounts;

  BankAccountSelectionDialog({
    super.key,
    required this.bankAccounts,
  });

  final aeropayController = AeropayController.instance;
  final paymentController = PaymentHandleController.instance;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.fromLTRB(20, 16, 8, 0),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Select your Account",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            splashRadius: 20,
            tooltip: 'Close',
            onPressed: () {
              Navigator.of(context).pop(); // Closes the dialog
            },
          ),
        ],
      ),
      content: SizedBox(
        height: MediaQuery.of(context).size.height * 0.4,
        width: double.maxFinite,
        child: bankAccounts.isNotEmpty
            ? ListView.separated(
                itemCount: bankAccounts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final account = bankAccounts[index];
                  return ListTile(
                    title: Text(account.accountType ?? 'Account'),
                    subtitle: Text("XXXX${account.accountLast4 ?? '----'} • "),
                    leading: Image.asset(
                      AppImages.aeropayLogo,
                      height: 32,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: Colors.black, size: 18),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.black12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    onTap: () {
                      Navigator.pop(context, account.bankAccountId ?? account.bankDetailsId);
                    },
                  );
                },
              )
            : Center(
                child: Text(
                  "No Bank Accounts Found\nPlease link a new account and try again",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.6),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Flexible(flex: 1, child: Divider()),
            Flexible(
              flex: 2,
              child: MyTextPoppines(
                text: "  OR ",
                fontSize: 20,
                color: Colors.black.withOpacity(0.6),
                fontWeight: FontWeight.w600,
              ),
            ),
            const Flexible(flex: 1, child: Divider()),
          ],
        ),
        const SizedBox(height: 20),
        Obx((){
          return aeropayController.isLinkAccountButtonLoading.value ? const Center(child: CircularProgressIndicator()) : ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
              minimumSize: const Size(double.maxFinite, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () async{

              await aeropayController.loadAerosyncSDKAndLinkAccount(context);
              Navigator.pop(context);
              // paymentController.handleLinkAndSplitPay(context);
            },
            child: const MyTextPoppines(
              text: "Link New Account",
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          );
        })

      ],
    );
  }

  static Future<bool?> showConfirmUserWithMFADialog(
    BuildContext context,
    String userId,
    String phoneNumber,
    String email,
  ) async {
    return await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmUserWithMFADialog(
        userId: userId,
        phoneNumber: phoneNumber,
        email: email,
      ),
    );
  }

  static Future<String?> show(
    BuildContext context,
    List<BankAccountModelDetails> bankAccounts,
  ) async {
    return await showDialog<String>(
      context: context,
      builder: (_) => BankAccountSelectionDialog(bankAccounts: bankAccounts),
    );
  }
}

class ConfirmUserWithMFADialog extends StatelessWidget {
  ConfirmUserWithMFADialog({
    super.key,
    required this.userId,
    required this.phoneNumber,
    required this.email,
  });

  final String userId;
  final String phoneNumber;
  final String email;
  final TextEditingController otpCodeController = TextEditingController();
  final RxBool isLoading = false.obs;
  final aeropayController = AeropayController.instance;
  final paymentController = PaymentHandleController.instance;

  void verifyCode(BuildContext context) async {
    isLoading.value = true;
    final otp = otpCodeController.text.trim();
    if (otp.isEmpty) {
      Get.snackbar("Error", "Please enter OTP");
      return;
    }

    Navigator.pop(context, otp); // ✅ Return the OTP entered by user
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    OutlineInputBorder lineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(width * 0.015),
      borderSide: BorderSide(
        width: width * 0.003,
        color: Colors.black.withOpacity(0.5),
      ),
    );
    return Obx(
      () => AlertDialog(
        backgroundColor: Colors.white,
        titlePadding:
            const EdgeInsets.only(right: 10, bottom: 10, top: 0, left: 20),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SizedBox(
              height: height * 0.01,
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.black),
              splashRadius: 20,
              tooltip: 'Close',
              onPressed: () {
                Navigator.of(context).pop(false); // Closes the dialog
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      "Verification Required",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 24,
                          color: Colors.black87),
                    ),
                    SizedBox(
                      height: height * 0.005,
                    ),
                    const Text(
                      "Please complete below verification",
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: height * 0.01,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.aeropayLogo,
                    height: 40,
                  ),
                  const Text(
                    "Aerosync Bank",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500),
                  )
                ],
              ),
              SizedBox(
                height: height * 0.03,
              ),
              MyTextPoppines(
                text: aeropayController.existUserDisplayMessage.value.isNotEmpty
                    ? aeropayController.existUserDisplayMessage.value
                    : "You've previously used Aeropay to pay another business. "
                        "Please verify your identity by entering the pin sent to your email $email.",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w400,
                color: Colors.black54,
                maxLines: 6,
              ),
              SizedBox(
                height: height * 0.025,
              ),
              SizedBox(
                height: height * 0.055,
                child: TextField(
                  controller: otpCodeController,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  cursorColor: Colors.black,
                  autofocus: false,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(8)
                  ],
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    label: const Text("Enter code"),
                    labelStyle:
                        const TextStyle(color: Colors.grey, fontSize: 14),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: width * 0.03,
                      vertical: height * 0.025,
                    ),
                    focusColor: Colors.black,
                    fillColor: Colors.white,
                    border: lineBorder,
                    enabledBorder: lineBorder,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.02),
                      borderSide: BorderSide(
                        color: Colors.blue.shade100,
                        width: width * 0.004,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.02),
                      borderSide: BorderSide(
                        color: Colors.red.shade500,
                        width: width * 0.004,
                      ),
                    ),
                    suffixIcon: const Icon(Icons.lock),
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.06,
              )
            ],
          ),
        ),
        actions: [
          isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    minimumSize: const Size(double.maxFinite, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  onPressed: () async {
                    if (otpCodeController.text.trim().isEmpty) {
                      Get.snackbar("Error", "Please enter OTP code",
                          backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    isLoading.value = true;
                    try {
                      final isVerified =
                          await aeropayController.confirmUserWithMFA(
                        userId: userId,
                        otpCode: otpCodeController.text.trim(),
                        phoneNumber: phoneNumber,
                      );
                      if (isVerified == true) {
                        Get.snackbar(
                          "Success",
                          "User verified successfully",
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );
                        aeropayController.isLoading.value = true;
                        Navigator.of(context).pop(true);

                        return;
                      }
                    } catch (e) {
                      Get.snackbar(
                        "Verification Failed",
                        e.toString().replaceFirst("Exception: ", ""),
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                        duration: const Duration(seconds: 4),
                      );
                    } finally {
                      isLoading.value = false;
                    }
                  },
                  child: const MyTextPoppines(
                    text: "Verify",
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
          SizedBox(
            height: height * 0.01,
          ),
        ],
      ),
    );
  }
}

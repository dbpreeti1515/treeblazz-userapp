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
                      Navigator.pop(context, account.bankDetailsId);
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
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade700,
            minimumSize: const Size(double.maxFinite, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          onPressed: () {
            paymentController.handleLinkAndSplitPay(context,true);
          },
          child: const MyTextPoppines(
            text: "Link New Account",
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  static Future<String?> showConfirmUserWithMFADialog(
    BuildContext context,
    String userId,
    String phoneNumber,
    String email,
  ) async {
    return await showDialog<String>(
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
                Navigator.of(context).pop(); // Closes the dialog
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
   content: SizedBox(
        width: double.maxFinite,
        height: height * 0.45, // <--- FIX
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: height * 0.01),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImages.aeropayLogo, height: 40),
                  const Text(
                    "Aerosync Bank",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                ],
              ),

              SizedBox(height: height * 0.015),

              if (aeropayController.existUserDisplayMessage.value != '')
                Column(
                  children: [
                    MyTextPoppines(
                      text: aeropayController.existUserDisplayMessage.value,
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w400,
                      color: Colors.black54,
                      maxLines: 5,
                    ),
                    SizedBox(height: height * 0.025),

                    SizedBox(
                      height: height * 0.055,
                      child: TextField(
                        controller: otpCodeController,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(8),
                        ],
                        decoration: InputDecoration(
                          label: const Text("Enter code"),
                          suffixIcon: const Icon(Icons.lock),
                        ),
                      ),
                    ),


                  ],
                )

              else
                SizedBox(
                  height: height * 0.45,// <--- IMPORTANT FIX
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(vertical: height * 0.015),
                    separatorBuilder: (_, __) => SizedBox(height: height * 0.015),
                    itemCount: aeropayController.bankAccounts.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(aeropayController.bankAccounts[index].accountType ?? 'Account'),
                        subtitle: Text("XXXX${aeropayController.bankAccounts[index].accountLast4 ?? '----'} • "),
                        leading: Image.asset(
                          AppImages.aeropayLogo,
                          height: 32,
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(color: Colors.black12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        onTap: () {
                          Navigator.pop(context,
                            aeropayController.bankAccounts[index].bankDetailsId,
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),

        actions: [

          Obx(() => isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                minimumSize: const Size.fromHeight(50), // 🔥 FIXED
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
                  await aeropayController.confirmUserWithMFA(
                    context: context,
                    userId: userId,
                    otpCode: otpCodeController.text.trim(),
                    phoneNumber: phoneNumber,
                  );

                  paymentController.handleLinkAndSplitPay(context, true);

                } finally {
                  isLoading.value = false;
                }
              },
              child: const MyTextPoppines(
                text: "Confirm",
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Expanded(child: Divider()),
              Text("  OR  "),
              Expanded(child: Divider()),
            ],
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                minimumSize: const Size.fromHeight(50), // 🔥 FIXED
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                paymentController.handleLinkAndSplitPay(context, true);
              },
              child: const MyTextPoppines(
                text: "Link New Account",
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

        ],


      ),
    );
  }
}

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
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
  final selectedIndex = RxnInt();
  final RxInt selectedAccountIndex = (-1).obs;

 final aeropayController = AeropayController.instance;
 final paymentController = PaymentHandleController.instance;

  void verifyCode(BuildContext context) async {
    isLoading.value = true;
    final otp = otpCodeController.text.trim();
    if (otp.isEmpty) {
      Get.snackbar("Error", "Please enter OTP");
      return;
    }
    Navigator.pop(context, otp); // :white_check_mark: Return the OTP entered by user
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    RxBool isSelected = false.obs;


    // return
    //   Obx((){
      return AlertDialog(
        backgroundColor: Colors.white,

        titlePadding:
        EdgeInsets.only(right: width* 0.02, bottom: height* 0.01, top: height* 0.002, left: width* 0.11),
        insetPadding: EdgeInsets.symmetric(horizontal: width* 0.05, vertical: height* 0.012),

        contentPadding: EdgeInsets.only(right: width * 0.07, bottom: height* 0.01, top: 0, left: width * 0.07),
        actionsPadding: EdgeInsets.only(left: width* 0.07,right: width* 0.07, bottom: height* 0.035,top: height* 0.025),
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),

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
                  crossAxisAlignment: CrossAxisAlignment.start,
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
          height: height * 0.45,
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
              SizedBox(height: height * 0.02),
                 if (aeropayController.existUserDisplayMessage.value != '')
             // if ('TTTTTTTTTT' == '')
                Column(
                  children: [
                    MyTextPoppines(
                      text: aeropayController.existUserDisplayMessage.value,
                      //text: "TTTTTTTTTT",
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
                Expanded(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.015,
                    ),
                    separatorBuilder: (_, __) => SizedBox(height: height * 0.015),
                    //itemCount: accounts.length,
                    itemCount: aeropayController.bankAccounts.length,
                    itemBuilder: (context, index) {
                      return
                        Obx((){
                        return
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black12),
                              borderRadius: BorderRadius.circular(6),
                              color: Colors.white,
                            ),
                            child: ListTile(
                                 title: Text(aeropayController.bankAccounts[index].accountType ?? 'Account'),
                           // title: Text(accounts[index].accountType),

                               subtitle: Text("XXXX${aeropayController.bankAccounts[index].accountLast4 ?? '----'} • "),
                            //  subtitle: Text("XXXX${accounts[index].accountLast4} • "),

                              leading: Image.asset(
                                AppImages.aeropayLogo,
                                height: 32,
                              ),
                              trailing:      Icon(
                                selectedAccountIndex.value == index
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: selectedAccountIndex.value == index ? Colors.green : Colors.grey,
                              ),
                              onTap: () {
                                selectedAccountIndex.value = index;
                                aeropayController.selectedBankAccount.value = aeropayController.bankAccounts[index];


                              },
                            ),
                          );
                      });
                    },
                  ),
                ),

            ],
          ),
        ),
        actions: [

          Obx(() => isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
              minimumSize: const Size.fromHeight(50), // :fire: FIXED
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () async {

              isLoading.value = true;
              try {
                log('---${aeropayController.existUserDisplayMessage.value}');
                if(aeropayController.existUserDisplayMessage.value != "" ){
                  if (otpCodeController.text.trim().isEmpty) {
                    Get.snackbar("Error", "Please enter OTP code",
                        backgroundColor: Colors.red, colorText: Colors.white);
                    return;
                  }
                  Navigator.maybePop(context);
                  await aeropayController.confirmUserWithMFA(
                    context: context,
                    userId: userId,
                    otpCode: otpCodeController.text.trim(),
                    phoneNumber: phoneNumber,
                  );


                }else{
                  //Save the account details to backend
                  log('Selected Bank Account: ${aeropayController.selectedBankAccount.value.userId}');
                  Navigator.pop(context);
                  paymentController.handleLinkAndSplitPay(context, true);




                  //Call the getBankDetails API

                }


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
          )),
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
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
              minimumSize: const Size.fromHeight(50), // :fire: FIXED
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () {
              // paymentController.handleLinkAndSplitPay(context, true);
              Navigator.pop(context);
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
    //});
  }
}


// class BankAccount {
//   final int bankAccountId;
//   final int userId;
//   final String bankName;
//   final String accountLast4;
//   final String name;
//   final String? externalBankAccountId;
//   final bool isSelected;
//   final String accountType;
//   final String status;
//   final int createdDate;
//
//   BankAccount({
//     required this.bankAccountId,
//     required this.userId,
//     required this.bankName,
//     required this.accountLast4,
//     required this.name,
//     required this.externalBankAccountId,
//     required this.isSelected,
//     required this.accountType,
//     required this.status,
//     required this.createdDate,
//   });
// }
//
// List<BankAccount> accounts = [
//   BankAccount(
//     bankAccountId: 1138430,
//     userId: 1499967,
//     bankName: "AerosyncBank(MFA)",
//     accountLast4: "3058",
//     name: "AerosyncChecking",
//     externalBankAccountId: null,
//     isSelected: false,
//     accountType: "checking",
//     status: "verified",
//     createdDate: 1763722286,
//   ),
//   BankAccount(
//     bankAccountId: 1138871,
//     userId: 1499967,
//     bankName: "AerosyncBank(MFA)",
//     accountLast4: "0482",
//     name: "AerosyncChecking",
//     externalBankAccountId: null,
//     isSelected: false,
//     accountType: "checking",
//     status: "verified",
//     createdDate: 1764315107,
//   ),
//   BankAccount(
//     bankAccountId: 1138876,
//     userId: 1499967,
//     bankName: "AerosyncBank(MFA)",
//     accountLast4: "2610",
//     name: "AerosyncChecking",
//     externalBankAccountId: null,
//     isSelected: false,
//     accountType: "checking",
//     status: "verified",
//     createdDate: 1764316077,
//   ),
//   BankAccount(
//     bankAccountId: 1138879,
//     userId: 1499967,
//     bankName: "AerosyncBank(MFA)",
//     accountLast4: "9510",
//     name: "AerosyncChecking",
//     externalBankAccountId: null,
//     isSelected: false,
//     accountType: "checking",
//     status: "verified",
//     createdDate: 1764318751,
//   ),
//   BankAccount(
//     bankAccountId: 1138883,
//     userId: 1499967,
//     bankName: "AerosyncBank(MFA)",
//     accountLast4: "8843",
//     name: "AerosyncChecking",
//     externalBankAccountId: null,
//     isSelected: true,
//     accountType: "checking",
//     status: "verified",
//     createdDate: 1764322209,
//   ),
// ];

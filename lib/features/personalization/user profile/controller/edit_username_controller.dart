import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/screens/profile_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class EditUsernameController extends GetxController {
  static EditUsernameController get instance => Get.find();

  // Variables
  final usernameController = TextEditingController();
  final editNameFormkey = GlobalKey<FormState>();
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;


  @override
  void onInit() {
    usernameController.text = userController.user.value.userName;
    super.onInit();
  }

  Future<void> saveUserData() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are updateing your information...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Form Validation
      if (!editNameFormkey.currentState!.validate()) {
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Update user's name in the Firebase Firestore
      Map<String, dynamic> data = {
        "userName": usernameController.text.trim(),
      };
      await userRepository.updateSingleField(data);

      // Update the user's name in the controller
      userController.user.value.userName = usernameController.text.trim();
      userController.user.refresh();


      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Your name has been updated successfully.',
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showWarning(title: e.toString());
    }
  }

  @override
  void onClose() {
    // Dispose the text editing controller when the controller is closed
    usernameController.dispose();
    super.onClose();
  }
}

// class ConfirmUserWithMFADialog extends StatelessWidget  {
//   ConfirmUserWithMFADialog({
//     super.key,
//     required this.userId,
//     required this.phoneNumber,
//     required this.email,
//   });
//
//   final String userId;
//   final String phoneNumber;
//   final String email;
//   final TextEditingController otpCodeController = TextEditingController();
//   final RxBool isLoading = false.obs;
//   final aeropayController = AeropayController.instance;
//   final paymentController = PaymentHandleController.instance;
//
//   void verifyCode(BuildContext context) async {
//     isLoading.value = true;
//     final otp = otpCodeController.text.trim();
//     if (otp.isEmpty) {
//       Get.snackbar("Error", "Please enter OTP");
//       return;
//     }
//
//     Navigator.pop(context, otp); // ✅ Return the OTP entered by user
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     OutlineInputBorder lineBorder = OutlineInputBorder(
//       borderRadius: BorderRadius.circular(width * 0.015),
//       borderSide: BorderSide(
//         width: width * 0.003,
//         color: Colors.black.withOpacity(0.5),
//       ),
//     );
//     return Obx(
//       () => AlertDialog(
//
//         backgroundColor: Colors.white,
//         titlePadding:
//             const EdgeInsets.only(right: 10, bottom: 10, top: 0, left: 20),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             SizedBox(
//               height: height * 0.01,
//             ),
//             IconButton(
//               icon: const Icon(Icons.close, color: Colors.black),
//               splashRadius: 20,
//               tooltip: 'Close',
//               onPressed: () {
//                 Navigator.of(context).pop(); // Closes the dialog
//               },
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Verification Required",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 24,
//                           color: Colors.black87),
//                     ),
//                     SizedBox(
//                       height: height * 0.005,
//                     ),
//                     const Text(
//                       "Please complete below verification",
//                       style: TextStyle(
//                           fontWeight: FontWeight.w400,
//                           fontSize: 16,
//                           color: Colors.black54),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//    content: SizedBox(
//         width: double.maxFinite,
//         height: height * 0.25, // <--- FIX
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SizedBox(height: height * 0.01),
//
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(AppImages.aeropayLogo, height: 40),
//                 const Text(
//                   "Aerosync Bank",
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontSize: 20,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 )
//               ],
//             ),
//
//             SizedBox(height: height * 0.015),
//
//             if (aeropayController.existUserDisplayMessage.value != '')
//               Column(
//                 children: [
//                   MyTextPoppines(
//                     text: aeropayController.existUserDisplayMessage.value,
//                     fontSize: width * 0.036,
//                     fontWeight: FontWeight.w400,
//                     color: Colors.black54,
//                     maxLines: 5,
//                   ),
//                   SizedBox(height: height * 0.025),
//
//                   SizedBox(
//                     height: height * 0.055,
//                     child: TextField(
//                       controller: otpCodeController,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                         LengthLimitingTextInputFormatter(8),
//                       ],
//                       decoration: InputDecoration(
//                         label: const Text("Enter code"),
//                         suffixIcon: const Icon(Icons.lock),
//                       ),
//                     ),
//                   ),
//
//
//                 ],
//               )
//
//             else
//               Expanded(
//
//                 child: ListView.separated(
//
//                   shrinkWrap: true,
//                   physics: const BouncingScrollPhysics(),
//                   padding: EdgeInsets.symmetric(vertical: height * 0.015),
//                   separatorBuilder: (_, __) => SizedBox(height: height * 0.015),
//                  itemCount: aeropayController.bankAccounts.length,
//                   itemBuilder: (context, index) {
//                     return Container(
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.black12),
//                         borderRadius: BorderRadius.circular(6),
//                         color: Colors.white,
//                       ),
//                       child: ListTile(
//                        title: Text(aeropayController.bankAccounts[index].accountType ?? 'Account'),
//
//                         subtitle: Text("XXXX${aeropayController.bankAccounts[index].accountLast4 ?? '----'} • "),
//
//                         leading: Image.asset(
//                           AppImages.aeropayLogo,
//                           height: 32,
//                         ),
//                         trailing: const Icon(Icons.arrow_forward_ios, size: 18),
//                         shape: RoundedRectangleBorder(
//                           side: const BorderSide(color: Colors.black12),
//                           borderRadius: BorderRadius.circular(6),
//                         ),
//                         onTap: () {
//                           Navigator.pop(context,
//                           //  aeropayController.bankAccounts[index].bankDetailsId,
//
//                           );
//                         },
//                       ),
//                     );
//                   },
//                 ),
//               ),
//           ],
//         ),
//       ),
//
//         actions: [
//
//           Obx(() => isLoading.value
//               ? const Center(child: CircularProgressIndicator())
//               : SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue.shade700,
//                 minimumSize: const Size.fromHeight(50), // 🔥 FIXED
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//               ),
//               onPressed: () async {
//                 if (otpCodeController.text.trim().isEmpty) {
//                   Get.snackbar("Error", "Please enter OTP code",
//                       backgroundColor: Colors.red, colorText: Colors.white);
//                   return;
//                 }
//
//                 isLoading.value = true;
//                 try {
//                   await aeropayController.confirmUserWithMFA(
//                     context: context,
//                     userId: userId,
//                     otpCode: otpCodeController.text.trim(),
//                     phoneNumber: phoneNumber,
//                   );
//
//                   paymentController.handleLinkAndSplitPay(context, true);
//
//                 } finally {
//                   isLoading.value = false;
//                 }
//               },
//               child: const MyTextPoppines(
//                 text: "Confirm",
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           )
//           ),
//
//           const SizedBox(height: 10),
//
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: const [
//               Expanded(child: Divider()),
//               Text("  OR  "),
//               Expanded(child: Divider()),
//             ],
//           ),
//
//           const SizedBox(height: 10),
//
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue.shade700,
//                 minimumSize: const Size.fromHeight(50), // 🔥 FIXED
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//               ),
//               onPressed: () {
//                 paymentController.handleLinkAndSplitPay(context, true);
//               },
//               child: const MyTextPoppines(
//                 text: "Link New Account",
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//
//         ],
//
//
//       ),
//     );
//   }
// }
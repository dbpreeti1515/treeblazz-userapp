// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:tree_blazz_01/features/payment/screen/widgets/payment_option.dart';
// import '../../../../data/models/bank_account_details_model.dart';
// import '../../../../utils/comman/my_button.dart';
// import '../../../../utils/constant/app_colors.dart';
// import '../../controller/aeropay_controller.dart';
// import '../../controller/payment_handle_controller.dart';
//
// class PaymentMethodList extends StatelessWidget {
//   final List<BankAccountModelDetails> accounts;
//   PaymentMethodList({
//     super.key,
//     required this.accounts,
//
//   });
//   final AeropayController controller = Get.put(AeropayController());
//   final  paymentHandleController = Get.put(PaymentHandleController());
//   @override
//   Widget build(BuildContext context) {
//
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ListView.builder(
//           shrinkWrap: true,
//
//           itemCount: accounts.length + 1, // Add 1 for "Link and Pay"
//           itemBuilder: (context, index) {
//             if (index == accounts.length) {
//               // This is the last item ("Link and Pay")
//               return Obx(() {
//                 final isSelected = controller.selectedIndex.value == index;
//                 return InkWell(
//                   highlightColor: Colors.blue,
//                   splashColor: Colors.black.withOpacity(0.1),
//                   hoverColor: Colors.red.withOpacity(0.8),
//                   focusColor: Colors.yellow.withOpacity(0.8),
//                   overlayColor: WidgetStateColor.resolveWith(
//                       (states) => AppColor.containerGreyBg),
//                   onTap: () {
//                     // Handle "Link and Pay" selection
//                     controller.selectedIndex.value = index;
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                           color: isSelected
//                               ? Colors.blueAccent
//                               : Colors.blueAccent.withOpacity(0.6),
//                           width: 1.5),
//                       borderRadius: BorderRadius.circular(12),
//                       color: isSelected ? Colors.blue.shade50 : Colors.white,
//                     ),
//                     child: Row(
//                       children: [
//                         // Left side text for "Link and Pay"
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Link New Bank & Confirm Payment",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               SizedBox(height: 4),
//                               Text(
//                                 "Link your new bank and pay securely",
//                                 style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.black.withOpacity(0.6)),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // Right side (Icon for the action)
//                         Icon(
//                           isSelected
//                               ? Icons.check_circle
//                               : Icons.radio_button_unchecked,
//                           color: isSelected ? Colors.blueAccent : Colors.grey,
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               });
//             } else {
//               // For normal bank account items
//               final item = accounts[index];
//               return Obx(() {
//                 final isSelected = controller.selectedIndex.value == index;
//                 return InkWell(
//                   highlightColor: Colors.blue,
//                   splashColor: Colors.black.withOpacity(0.1),
//                   hoverColor: Colors.red.withOpacity(0.8),
//                   focusColor: Colors.yellow.withOpacity(0.8),
//                   overlayColor: WidgetStateColor.resolveWith(
//                       (states) => AppColor.containerGreyBg),
//                   onTap: () {
//                     // Handle bank account selection
//                     controller.selectedIndex.value = index;
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: BankMethodTile(
//                       index: index,
//                       bankDetailsId: item.toString(),
//                       onTap: () => controller.selectAccount(index),
//                     ),
//                   ),
//                 );
//               });
//             }
//           },
//         ),
//
//         SizedBox(height: height * 0.02),
//         // Enable the Continue button if an item is selected
//         Obx(() {
//           return controller.isLoading.value
//               ? Center(
//                   child: CircularProgressIndicator(
//                     color: Colors.grey,
//                   ),
//                 )
//               : CustomButton(
//                   onTap: controller.selectedIndex.value == -1
//                       ? () {}
//                       : () {
//                           if (controller.selectedIndex.value == null) {
//                             Get.snackbar("Error",
//                                 "Please select a bank or 'Link & Pay' option.",
//                                 snackPosition: SnackPosition.BOTTOM,
//                                 backgroundColor: Colors.redAccent);
//                           } else {
//                             // Handle continue action for selected item
//                             paymentHandleController.handleContinueAction(context,accounts);
//                           }
//                         },
//                   text: "Continue",
//                 );
//         }),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/payment/screen/widgets/payment_option.dart';
import '../../../../data/models/bank_account_details_model.dart';
import '../../../../utils/comman/my_button.dart';
import '../../controller/aeropay_controller.dart';
import '../../controller/payment_handle_controller.dart';

class PaymentMethodList extends StatelessWidget {
  final List<BankAccountModelDetails> accounts;

  PaymentMethodList({
    super.key,
    required this.accounts,
  });

  final AeropayController controller = Get.put(AeropayController());
  final PaymentHandleController paymentHandleController =
      Get.put(PaymentHandleController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // List of accounts first, then extra options
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: accounts.length + 2, // extra 2 for fixed options
          itemBuilder: (context, index) {
            // First, handle dynamic accounts
            if (index < accounts.length) {
              final item = accounts[index];
              return Obx(() {
                final isSelected = controller.selectedIndex.value == index;
                return InkWell(
                    highlightColor: Colors.blue,
                    splashColor: Colors.transparent,
                    overlayColor: WidgetStateColor.resolveWith(
                        (states) => Colors.transparent),
                    onTap: () {
                      controller.selectedIndex.value = index;
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected ? Colors.blueAccent : Colors.grey,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        color: isSelected ? Colors.blue.shade50 : Colors.white,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Bank of America, Adv. Checking",
                              style: TextStyle(
                                fontSize: width * 0.036,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: isSelected ? Colors.blueAccent : Colors.grey,
                          ),
                        ],
                      ),
                    ));
              });
            }

            // Then, handle the 2 extra options below
            final extraIndex = index - accounts.length;
            // if (extraIndex == 0) {
            //   return Obx(() {
            //     final isSelected = controller.selectedIndex.value == -1;
            //     return InkWell(
            //       highlightColor: Colors.blue,
            //       splashColor: Colors.transparent,
            //       overlayColor: WidgetStateColor.resolveWith(
            //               (states) => Colors.transparent),
            //       onTap: () => controller.selectedIndex.value = -1,
            //       child: Container(
            //         margin: const EdgeInsets.only(bottom: 12),
            //         padding: const EdgeInsets.all(16),
            //         decoration: BoxDecoration(
            //           border: Border.all(
            //             color: isSelected
            //                 ? Colors.blueAccent
            //                 : Colors.black54,
            //             width: 1.5,
            //           ),
            //           borderRadius: BorderRadius.circular(12),
            //           color: isSelected ? Colors.blue.shade50 : Colors.white,
            //         ),
            //         child: Row(
            //           children: [
            //             Expanded(
            //               child: Text(
            //                 "Chase Bank, Checking",
            //                 style: TextStyle(
            //                   fontSize: width * 0.036,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //               ),
            //             ),
            //             Icon(
            //               isSelected
            //                   ? Icons.check_circle
            //                   : Icons.radio_button_unchecked,
            //               color: isSelected ? Colors.blueAccent : Colors.grey,
            //             ),
            //           ],
            //         ),
            //       ),
            //     );
            //   });
            // }

            // Option 1: Bank of America
            if (extraIndex == 1) {
              return Obx(() {
                final isSelected = controller.selectedIndex.value == -2;
                return InkWell(
                  highlightColor: Colors.blue,
                  splashColor: Colors.transparent,
                  overlayColor: WidgetStateColor.resolveWith(
                      (states) => Colors.transparent),
                  onTap: () => controller.selectedIndex.value = -2,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: BankMethodTile(
                      index: -2,
                      onTap: () {
                        controller.selectAccount(-2);
                        print('link payment ${controller.selectedIndex.value}');
                      },
                    ),
                  ),
                );
              });
            }

            // Option 2: Chase Bank

            return const SizedBox();
          },
        ),

        SizedBox(height: height * 0.02),

        // Continue Button
        Obx(() {
          return controller.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.grey),
                )
              : CustomButton(
                  onTap:
                      // controller.selectedIndex.value == -2
                      //           ? () {} :
                      () {
                    print(
                        'selected index value is ${controller.selectedIndex.value}');
                    if (controller.selectedIndex.value == null) {
                      Get.snackbar("Error",
                          "Please select a bank or 'Link & Pay' option.",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.redAccent);
                    } else {
                      // Handle continue action for selected item
                      paymentHandleController.handleContinueAction(
                          context, accounts);
                    }
                  },
                  text: "Continue",
                );
        }),
      ],
    );
  }
}

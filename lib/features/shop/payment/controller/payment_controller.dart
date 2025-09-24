import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/payment_user_model.dart';

class PaymentController extends GetxController {
  static PaymentController get instance => Get.find();

  // Variables
  final Rx<String> _merchantToken = ''.obs;
  final Rx<String> _userForMerchantToken = ''.obs;
  final _paymentUser = PaymentUser.emptyUser().obs;
  final _aggregatorUrl = ''.obs;
  final _aggregatorToken = ''.obs;
  final _aggregatorUserId = ''.obs;
  final _aggregatorUserPassword = ''.obs;
  final _bankAccountId = ''.obs;
  // Getters

  // Functions

  //* --------------[ Merchant Token ]--------------

  // --
  void generateMerchantToken() {}

  // --
  void generateUserForMerchantToken() {}

  //* ----------------[ Create a User ]----------------
  // --[Post/Token UserForMerchantToken]---[Post/user]

  // --
  void createUser() {}

  // --
  void confrimUserIdentity() {}

  // --
  void fetchUser() {}

  //* ----------------[ Link Bank Account ]----------------
  // --[Post/Token UserForMerchantToken]---[Get/aggregatorCredentials]---[Launch Aggregator Widget]---[Post/linkBankAccountFromAggregator]

  // --
  void getAggregatorCredentials() {}

  // --
  void linkBankAccountFromAggregator() {}

  //* ----------------[ Payment ]----------------
  // --[Post/Token UserForMerchantToken]---[Get/User]---[Post/transaction]

  // --
  void createTransaction() {}
}
// Container(
//   padding: const EdgeInsets.all(16),
//   decoration: BoxDecoration(
//     border: Border.all(color: borderColor, width: 1.5),
//     borderRadius: BorderRadius.circular(12),
//     color: isSelected ? Colors.blue.shade50 : Colors.white,
//   ),
//   child: Row(
//     children: [
//       // Left side text
//       Expanded(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Pay by Bank",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Text("via ", style: TextStyle(fontSize: 12)),
//                 // Replace with your Svg asset if needed:
//                 // SvgPicture.asset(AppImages.aeropayLogo, height: height * 0.025),
//                 Container(
//                   height: height * 0.025,
//                   width: height * 0.025,
//                   decoration: BoxDecoration(
//                     color: Colors.teal.shade400,
//                     borderRadius: BorderRadius.circular(3),
//                   ),
//                 ),
//                 const SizedBox(width: 4),
//                 const Text(
//                   "aeropay",
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 6),
//             SizedBox(
//               width: width * 0.6,
//               child: Text(
//                 bankDetailsId,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.black87,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//
//       // Right side bank logos + selection icon
//       Row(
//         children: [
//           _bankLogoBox(child: const Text("BofA", style: TextStyle(fontSize: 11))),
//           const SizedBox(width: 8),
//           _bankLogoBox(child: const Text("Chase", style: TextStyle(fontSize: 11))),
//           const SizedBox(width: 8),
//           _bankLogoBox(child: const Text("Citi", style: TextStyle(fontSize: 11))),
//           const SizedBox(width: 8),
//           Icon(
//             isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
//             color: isSelected ? Colors.blueAccent : Colors.grey,
//           ),
//         ],
//       ),
//     ],
//   ),
// ),
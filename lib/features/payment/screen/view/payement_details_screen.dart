// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
//
// class PaymentTrackingScreen extends StatelessWidget {
//   final String orderId;
//
//   const PaymentTrackingScreen({super.key, required this.orderId});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Payment Status'),
//         centerTitle: true,
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('Transactions')
//             .where('orderId', isEqualTo: orderId)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(child: Text('Waiting for transaction data...'));
//           }
//
//           var data = snapshot.data!.docs.first.data() as Map<String, dynamic>;
//           var overallStatus = data['paymentStatus']?['paymentStatus'] ?? 'pending';
//           var totalAmount = data['totalAmount'] ?? '0.00';
//
//           bool isCompleted = overallStatus == 'completed';
//
//           return Center(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     isCompleted ? Icons.check_circle : Icons.hourglass_top,
//                     size: 100,
//                     color: isCompleted ? Colors.green : Colors.orange,
//                   ),
//                   const SizedBox(height: 24),
//
//                   Text(
//                     isCompleted ? 'Payment Successful!' : 'Processing Payment...',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: isCompleted ? Colors.green : Colors.orange,
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//
//                   Text(
//                     isCompleted
//                         ? 'Your payment of \$$totalAmount has been processed successfully. Your order is now confirmed.'
//                         : 'We are securely processing your \$$totalAmount payment. This screen will update automatically.',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey,
//                       height: 1.5,
//                     ),
//                   ),
//                   const SizedBox(height: 32),
//
//                   // --- NEW RECEIPT / REFERENCE BLOCK ---
//                   if (isCompleted)
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade100,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.grey.shade300),
//                       ),
//                       child: Column(
//                         children: [
//                           const Text(
//                             'Order Reference Number',
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.black54,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             // Shorten the Order ID to make it readable for the customer
//                             '#${orderId.length > 8 ? orderId.substring(0, 8).toUpperCase() : orderId.toUpperCase()}',
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               letterSpacing: 1.2,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                   const SizedBox(height: 48),
//
//                   if (isCompleted)
//                     ElevatedButton(
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green,
//                         minimumSize: const Size(double.infinity, 54),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: const Text(
//                         'View My Order',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class PaymentTrackingScreen extends StatelessWidget {
  final String orderId;

  const PaymentTrackingScreen({super.key, required this.orderId});

  String _formatDateString(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(dateStr).toLocal();
      return DateFormat('MMM dd, yyyy • hh:mm a').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(
        text: 'Payment Details',
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Transactions')
            .where('orderId', isEqualTo: orderId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: MyTextPoppines(
                text: 'Waiting for transaction data...',
                color: AppColor.greyColor,
              ),
            );
          }

          var data = snapshot.data!.docs.first.data() as Map<String, dynamic>;
          var overallStatus =
              data['paymentStatus']?['paymentStatus'] ?? 'pending';
          bool isCompleted = overallStatus == 'completed';

          // 1. Extract Invoice Details
          var totalAmount = data['totalAmount'] ?? '0.00';
          var itemPrice = data['itemPrice'] ?? '0.00';
          var taxFee = data['taxFee'] ?? '0.00';
          var serviceFee = data['serviceFee'] ?? '0.00';
          var shippingFee = data['shippingFee'] ?? '0.00';
          var discount = data['discount'] ?? '0.00';

          // Timestamps & Details
          var timestamps = data['timestamps'] ?? {};
          var createdAt = timestamps['createdAt'];
          var billGeneratedAt = data['billGeneratedAt'] ?? createdAt;
          var transactionId = data['transactionId'] ?? 'N/A';

          // 2. Extract Aeropay Splits
          var splits = data['splitTransactions'] as List<dynamic>? ?? [];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- HEADER SECTION ---
                Center(
                  child: Column(
                    children: [
                      Icon(
                        isCompleted ? Icons.check_circle : Icons.hourglass_top,
                        size: 80,
                        color: isCompleted ? AppColor.green : AppColor.golden,
                      ),
                      const SizedBox(height: 12),
                      MyTextPoppines(
                        text: isCompleted
                            ? 'Payment Successful'
                            : 'Processing Payment',
                        fontSize: width * 0.055,
                        fontWeight: FontWeight.bold,
                        color: isCompleted ? AppColor.green : AppColor.golden,
                      ),
                      const SizedBox(height: 8),
                      MyTextPoppines(
                        text: 'Order #$orderId',
                        fontSize: width * 0.035,
                        color: AppColor.greyColor,
                      ),
                      const SizedBox(height: 4),
                      MyTextPoppines(
                        text: _formatDateString(billGeneratedAt),
                        fontSize: width * 0.035,
                        color: AppColor.greyColor,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // --- INVOICE SUMMARY SECTION ---
                MyTextPoppines(
                  text: 'Invoice Summary',
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColor.containerGreyBorder),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildInvoiceRow(
                          'Items Subtotal', '\$$itemPrice', context),
                      _buildInvoiceRow('Tax', '\$$taxFee', context),
                      _buildInvoiceRow('Service Fee', '\$$serviceFee', context),
                      _buildInvoiceRow(
                          'Shipping Fee', '\$$shippingFee', context),
                      if (double.tryParse(discount.toString()) != null &&
                          double.parse(discount.toString()) > 0)
                        _buildInvoiceRow('Discount', '-\$$discount', context,
                            isDiscount: true),
                      const Divider(height: 24, color: AppColor.lightBlue),
                      _buildInvoiceRow(
                          'Total Amount', '\$$totalAmount', context,
                          isTotal: true),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // --- AEROPAY REAL TRANSACTION RECORDS ---
                MyTextPoppines(
                  text: 'Aeropay Transaction Records',
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 8),
                MyTextPoppines(
                  text:
                      'For your security, this payment was processed in secure routed batches.',
                  fontSize: width * 0.032,
                  color: AppColor.greyColor,
                  maxLines: 2,
                ),
                const SizedBox(height: 16),

                // Show Main Transaction ID
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColor.lightBlueBg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColor.containerGreyBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyTextPoppines(
                        text:
                        //'Master Txn ID',
                        'Transaction ID',
                        fontSize: width * 0.035,
                        color: AppColor.darkBlue,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: MyTextPoppines(
                          text: transactionId.toString(),
                          fontSize: width * 0.032,
                          color: AppColor.greyColor,
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                ),

                // // Iterate through the real split transactions
                // ...splits.map((split) {
                //   bool splitComplete = split['success'] == true ||
                //       split['status'] == 'completed';
                //   return Container(
                //     margin: const EdgeInsets.only(bottom: 12),
                //     padding: const EdgeInsets.all(16),
                //     decoration: BoxDecoration(
                //       color: AppColor.white,
                //       borderRadius: BorderRadius.circular(12),
                //       border: Border.all(color: AppColor.containerGreyBorder),
                //       boxShadow: [
                //         BoxShadow(
                //           color: AppColor.black.withOpacity(0.03),
                //           blurRadius: 10,
                //           offset: const Offset(0, 4),
                //         ),
                //       ],
                //     ),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             MyTextPoppines(
                //               text: split['merchantName'] ?? 'Merchant',
                //               fontWeight: FontWeight.bold,
                //               fontSize: width * 0.04,
                //             ),
                //             MyTextPoppines(
                //               text: '\$${split['amount']}',
                //               fontWeight: FontWeight.bold,
                //               fontSize: width * 0.04,
                //             ),
                //           ],
                //         ),
                //         const SizedBox(height: 12),
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             MyTextPoppines(
                //               text: 'Time:',
                //               color: AppColor.greyColor,
                //               fontSize: width * 0.032,
                //             ),
                //             MyTextPoppines(
                //               text: _formatDateString(split['timestamp']),
                //               color: AppColor.greyColor,
                //               fontSize: width * 0.032,
                //             ),
                //           ],
                //         ),
                //         const SizedBox(height: 6),
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             MyTextPoppines(
                //               text: 'Txn ID:',
                //               color: AppColor.greyColor,
                //               fontSize: width * 0.032,
                //             ),
                //             const SizedBox(width: 8),
                //             Expanded(
                //               child: MyTextPoppines(
                //                 text:
                //                     split['transactionId']?.toString() ?? 'N/A',
                //                 color: AppColor.greyColor,
                //                 fontSize: width * 0.032,
                //                 textAlign: TextAlign.right,
                //               ),
                //             ),
                //           ],
                //         ),
                //         const SizedBox(height: 6),
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             MyTextPoppines(
                //               text: 'Status:',
                //               color: AppColor.greyColor,
                //               fontSize: width * 0.032,
                //             ),
                //             Row(
                //               children: [
                //                 Icon(
                //                   splitComplete
                //                       ? Icons.check_circle
                //                       : Icons.access_time_filled,
                //                   size: 14,
                //                   color: splitComplete
                //                       ? AppColor.green
                //                       : AppColor.golden,
                //                 ),
                //                 const SizedBox(width: 4),
                //                 MyTextPoppines(
                //                   text: splitComplete ? 'COMPLETED' : 'PENDING',
                //                   color: splitComplete
                //                       ? AppColor.green
                //                       : AppColor.golden,
                //                   fontSize: width * 0.03,
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //               ],
                //             ),
                //           ],
                //         ),
                //       ],
                //     ),
                //   );
                // }),
                //
                // const SizedBox(height: 32),
                //
                // // --- CONTINUE BUTTON ---
                // if (isCompleted)
                //   SizedBox(
                //     width: double.infinity,
                //     height: 54,
                //     child: ElevatedButton(
                //       onPressed: () => Navigator.of(context).pop(),
                //       style: ElevatedButton.styleFrom(
                //         backgroundColor: AppColor.green,
                //         shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(8),
                //         ),
                //       ),
                //       child: MyTextPoppines(
                //         text: 'Return',
                //         color: AppColor.white,
                //         fontSize: width * 0.04,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //   ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Helper widget to build the invoice rows
  Widget _buildInvoiceRow(String label, String value, BuildContext context,
      {bool isTotal = false, bool isDiscount = false}) {
    final width = MediaQuery.sizeOf(context).width;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyTextPoppines(
            text: label,
            fontSize: isTotal ? width * 0.04 : width * 0.035,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColor.black : AppColor.textDarkBlue,
          ),
          MyTextPoppines(
            text: value,
            fontSize: isTotal ? width * 0.04 : width * 0.035,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isDiscount
                ? AppColor.redColor
                : (isTotal ? AppColor.black : AppColor.black),
          ),
        ],
      ),
    );
  }
}

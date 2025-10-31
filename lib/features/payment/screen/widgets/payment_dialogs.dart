import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
              title: Text("${account.accountType ?? 'Account'}"),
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
            backgroundColor: Colors.blue,
            minimumSize: const Size(double.maxFinite, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          onPressed: () {

            paymentController.handleLinkAndPay(context);
          },
          child: const MyTextPoppines(
            text: "Link New Account",
            color: Colors.white,
          ),
        ),
      ],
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

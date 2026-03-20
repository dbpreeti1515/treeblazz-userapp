import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../data/models/bank_account_details_model.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_images.dart';
import '../../controller/aeropay_controller.dart';

/// Dialog for selecting a bank account from available accounts
class BankAccountSelectionDialog extends StatelessWidget {
  const BankAccountSelectionDialog({
    super.key,
    required this.bankAccounts,
  });

  final List<BankAccountModelDetails> bankAccounts;

  AeropayController get _aeropayController => AeropayController.instance;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.fromLTRB(20, 16, 8, 0),
      title: _buildTitle(context),
      content: _buildContent(context),
      actions: _buildActions(context),
    );
  }

  /// Builds the dialog title with close button
  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Select your Account',
          style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: MediaQuery.of(context).size.width* 0.051),
        ),
        IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          splashRadius: 20,
          tooltip: 'Close',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  /// Builds the dialog content with bank account list
  Widget _buildContent(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.4,
      width: double.maxFinite,
      child: bankAccounts.isNotEmpty ? _buildAccountList() : _buildEmptyState(),
    );
  }

  /// Builds the list of bank accounts
  Widget _buildAccountList() {
    return ListView.separated(
      itemCount: bankAccounts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final account = bankAccounts[index];
        return _buildAccountTile(context, account);
      },
    );
  }

  /// Builds a single account tile
  Widget _buildAccountTile(
    BuildContext context,
    BankAccountModelDetails account,
  ) {
    return ListTile(
      title: Text(account.accountType ?? 'Account'),
      subtitle: Text('XXXX${account.accountLast4 ?? '----'} • '),
      leading: Image.asset(
        AppImages.aeropayLogo,
        height: 32,
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.black,
        size: 18,
      ),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.black12),
        borderRadius: BorderRadius.circular(6),
      ),
      onTap: () {
        Navigator.pop(
          context,
          account.bankAccountId ?? account.bankDetailsId,
        );
      },
    );
  }

  /// Builds empty state when no accounts are available
  Widget _buildEmptyState() {
    return Center(
      child: Text(
        'No Bank Accounts Found\nPlease link a new account and try again',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.black.withValues(alpha: 0.6),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// Builds the dialog actions (OR divider and Link New Account button)
  List<Widget> _buildActions(BuildContext context) {
    return [
      _buildDivider(),
      const SizedBox(height: 20),
      _buildLinkAccountButton(context),
    ];
  }

  /// Builds the OR divider
  Widget _buildDivider() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Flexible(flex: 1, child: Divider()),
        Flexible(
          flex: 2,
          child: MyTextPoppines(
            text: '  OR ',
            fontSize: 20,
            color: Colors.black.withValues(alpha: 0.6),
            fontWeight: FontWeight.w600,
          ),
        ),
        const Flexible(flex: 1, child: Divider()),
      ],
    );
  }

  /// Builds the Link New Account button
  Widget _buildLinkAccountButton(BuildContext context) {
    return Obx(() {
      return _aeropayController.isLinkAccountButtonLoading.value
          ? const Center(child: CircularProgressIndicator())
          : ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                minimumSize: const Size(double.maxFinite, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () => _handleLinkAccount(context),
              child: const MyTextPoppines(
                text: 'Link New Account',
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            );
    });
  }

  /// Handles link account button press
  Future<void> _handleLinkAccount(BuildContext context) async {
    await _aeropayController.loadAerosyncSDKAndLinkAccount(context);
    Navigator.pop(context);
  }

  // ============================================================================
  // Static Methods
  // ============================================================================

  /// Shows the bank account selection dialog
  static Future<String?> show(
    BuildContext context,
    List<BankAccountModelDetails> bankAccounts,
  ) async {
    return await showDialog<String>(
      context: context,
      builder: (_) => BankAccountSelectionDialog(
        bankAccounts: bankAccounts,
      ),
    );
  }

  /// Shows the MFA confirmation dialog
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
}

/// Dialog for confirming user identity with MFA (OTP verification)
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

  AeropayController get _aeropayController => AeropayController.instance;

  final TextEditingController _otpCodeController = TextEditingController();
  final RxBool _isLoading = false.obs;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final height = size.height;
    final width = size.width;

    return Obx(
      () => AlertDialog(
        backgroundColor: Colors.white,
        titlePadding: const EdgeInsets.only(
          right: 10,
          bottom: 10,
          top: 0,
          left: 20,
        ),
        title: _buildTitle(context, height),
        content: _buildContent(context, height, width),
        actions: _buildActions(context),
      ),
    );
  }

  /// Builds the dialog title
  Widget _buildTitle(BuildContext context, double height) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(height: height * 0.01),
        IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          splashRadius: 20,
          tooltip: 'Close',
          onPressed: () => Navigator.of(context).pop(false),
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
                  'Verification Required',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 24,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: height * 0.005),
                const Text(
                  'Please complete below verification',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// Builds the dialog content
  Widget _buildContent(
    BuildContext context,
    double height,
    double width,
  ) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: height * 0.01),
          _buildHeader(),
          SizedBox(height: height * 0.03),
          _buildMessage(width),
          SizedBox(height: height * 0.025),
          _buildOtpInput(context, height, width),
          SizedBox(height: height * 0.06),
        ],
      ),
    );
  }

  /// Builds the header with logo and title
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          AppImages.aeropayLogo,
          height: 40,
        ),
        const Text(
          'Aerosync Bank',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  /// Builds the message text
  Widget _buildMessage(double width) {
    final message = _aeropayController.existUserDisplayMessage.value.isNotEmpty
        ? _aeropayController.existUserDisplayMessage.value
        : "You've previously used Aeropay to pay another business. "
            'Please verify your identity by entering the pin sent to your email $email.';

    return MyTextPoppines(
      text: message,
      fontSize: width * 0.036,
      fontWeight: FontWeight.w400,
      color: Colors.black54,
      maxLines: 6,
    );
  }

  /// Builds the OTP input field
  Widget _buildOtpInput(BuildContext context, double height, double width) {
    final lineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(width * 0.015),
      borderSide: BorderSide(
        width: width * 0.003,
        color: Colors.black.withValues(alpha: 0.5),
      ),
    );

    return SizedBox(
      height: height * 0.055,
      child: TextField(
        controller: _otpCodeController,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        cursorColor: Colors.black,
        autofocus: false,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(8),
        ],
        textInputAction: TextInputAction.done,
        keyboardType: TextInputType.visiblePassword,
        decoration: InputDecoration(
          label: const Text('Enter code'),
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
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
    );
  }

  /// Builds the dialog actions (Verify button)
  List<Widget> _buildActions(BuildContext context) {
    return [
      _isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : _buildVerifyButton(context),
      SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
    ];
  }

  /// Builds the Verify button
  Widget _buildVerifyButton(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade700,
        minimumSize: const Size(double.maxFinite, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      onPressed: () => _handleVerify(context),
      child: const MyTextPoppines(
        text: 'Verify',
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// Handles verify button press
  Future<void> _handleVerify(BuildContext context) async {
    final otpCode = _otpCodeController.text.trim();

    if (otpCode.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter OTP code',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    _isLoading.value = true;

    try {
      final isVerified = await _aeropayController.confirmUserWithMFA(
        userId: userId,
        otpCode: otpCode,
        phoneNumber: phoneNumber,
      );

      if (isVerified) {
        Get.snackbar(
          'Success',
          'User verified successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        _aeropayController.isLoading.value = true;
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      Get.snackbar(
        'Verification Failed',
        e.toString().replaceFirst('Exception: ', ''),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
    } finally {
      _isLoading.value = false;
    }
  }
}

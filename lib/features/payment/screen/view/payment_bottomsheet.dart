import 'dart:convert';
import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import '../../../../controllers/user_controller.dart';
import '../../../../data/models/bank_account_details_model.dart';
import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../controller/aeropay_controller.dart';
import '../widgets/bank_logo.dart';
import '../widgets/payment_method_list.dart';
import '../widgets/payment_option.dart';

class BankConnectBottomSheet extends StatelessWidget {
  final orderController = OrderController.instance;
  final AeropayController controller = Get.put(AeropayController());

  final userController = UserController.instance;

   BankConnectBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final accounts = ["Bank of America", "Chase", "Citi"];
    final size = MediaQuery.of(context).size;

    return Obx(() {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                      onPressed: () {
                        Navigator.maybePop(context);
                        controller.isLoading.value = false;
                      },
                      icon: Icon(Icons.close, size: width * 0.08, color: Colors.black))),


              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.aeropayLogo,
                    height: height * 0.050,
                  ),
                  MyTextPoppines(
                    text: "aeropay",
                    fontSize: width * 0.081,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  )
                ],
              ),
              SizedBox(height: height * 0.025),


              MyTextPoppines(
                text: 'Link you bank and pay with one click',
                fontSize: width * 0.041,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.7),
                textAlign: TextAlign.center,
                height: height * 0.0014,
              ),

              // Connect Description
              SizedBox(height: height * 0.02),
              MyTextPoppines(
                text:
                'You will be directed to your bank to aerosync. Link your bank account to aerosync and make secure, direct payments with Aerosync.',
                fontSize: width * 0.036,
                fontWeight: FontWeight.w400,
                color: Colors.black.withOpacity(0.7),
                maxLines: 4,
              ),

              SizedBox(height: height * 0.02),

              PaymentMethodList(
                accounts: userController.user.value.accounts,
              ),

              SizedBox(height: height * 0.02),

              Align(
                alignment: Alignment.center,
                child: MyTextSansPro(
                  text: 'Pay securely with Aeropay',
                  fontSize: width * 0.041,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.7),
                  textAlign: TextAlign.center,
                  height: height * 0.0014,
                ),
              ),
              SizedBox(height: height * 0.025),
            ],
          ),
        ),
      );
    });
  }
}

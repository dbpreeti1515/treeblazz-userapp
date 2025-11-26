
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../controllers/user_controller.dart';
import '../../../../utils/constant/app_images.dart';
import '../../controller/aeropay_controller.dart';
import 'bank_logo.dart';

class BankMethodTile extends StatelessWidget {
  BankMethodTile({
    super.key,
    required this.index,

    required this.onTap,
  });

  final int index;

  final VoidCallback onTap;


  final userController = UserController.instance;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AeropayController>();
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Stack(
      clipBehavior: Clip.none,
      children: [

        Obx(() {
          final isSelected = controller.selectedIndex.value == index;
          final borderColor = isSelected
              ? Colors.blueAccent
              : Colors.black54;

          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
                borderRadius: BorderRadius.circular(12),
                splashColor: Colors.blueAccent.withOpacity(0.08),
                highlightColor: Colors.blueAccent.withOpacity(0.06),
                onTap: onTap,
                child: Stack(
                  children: [
                    Container(
                      padding:  const EdgeInsets.only(top: 10,bottom: 16,left: 16,right: 16),
                      decoration: BoxDecoration(
                        border:
                        Border.all(color: borderColor, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                        color: isSelected ? Colors.blue.shade50 : Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                           Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Text(
                                "Link New Bank & Confirm Payment",
                                style: TextStyle(
                                  fontSize: width*0.041,
                                  fontWeight: FontWeight.w700,
                                ),
                                                         ),

                               Padding(
                                 padding: const EdgeInsets.only(top: 8.0),
                                 child: Icon(
                                   isSelected
                                       ? Icons.check_circle
                                       : Icons.radio_button_unchecked,
                                   color: isSelected ? Colors.blueAccent : Colors.grey,


                                 ),
                               ),
                             ],
                           ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            spacing: width*0.05,
                            children: [
                              // Left side text

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                   Text(
                                    "Pay by Bank",
                                    style: TextStyle(
                                      fontSize: width*0.041,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                       Text(
                                        "via ",
                                        style: TextStyle(fontSize: width*0.036),
                                      ),
                                      Image.asset( AppImages.aeropayLogo,
                                        height: height * 0.025,
                                      ),
                                       Text(
                                        "aeropay",
                                        style: TextStyle(
                                          fontSize: width*0.036,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),

                                ],
                              ),
                              Row(
                                children: [
                                  ...List.generate(
                                    4,
                                        (index) {
                                      // Create a list of your bank logos
                                      final logos = [
                                        AppImages.bankOfAmericaLogo,
                                        AppImages.capitalOneBank,
                                        AppImages.chaseLogoBank,
                                        AppImages.wellsFargoBnak,
                                      ];
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 8.0),
                                        child: BankLogo(url: logos[index]),
                                      );
                                    },
                                  ),
                                  Container(
                                    height: 30,
                                    width: 30,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(6),
                                      border:
                                      Border.all(color: Colors.grey.shade300),
                                    ),
                                    child: const Center(
                                      child: Text(
                                        "•••",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey,
                                          height: 1.1, // Adjust vertical alignment
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  )
                                ],
                              ),



                           //   Right side bank logos
                              // Row(
                              //   children: [
                              //
                              //
                              //
                              //
                              //     BankLogo(url: AppImages.bankOfAmericaLogo),
                              //     const SizedBox(width: 8),
                              //     BankLogo(url: AppImages.chaseLogo),
                              //     const SizedBox(width: 8),
                              //     BankLogo(url: AppImages.citiLogo),
                              //     const SizedBox(width: 8),
                              //     Container(
                              //       height: 35,
                              //       width: 35,
                              //       padding: const EdgeInsets.all(4),
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(6),
                              //         border:
                              //         Border.all(color: Colors.grey.shade300),
                              //       ),
                              //       child: Text(
                              //         "•••",
                              //         style: TextStyle(
                              //           fontSize: 16,
                              //           color: Colors.grey,
                              //         ),
                              //         textAlign: TextAlign.center,
                              //       ),
                              //     )
                              //   ],
                              // ),

                            ],
                          ),
                        ],
                      ),
                    ),
                    // Positioned(
                    //   top: -10,
                    //   left: 20,
                    //   child: Container(
                    //     // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    //     padding: const EdgeInsets.only(
                    //       top: 10,
                    //       bottom: 2,
                    //       left: 10,
                    //       right: 10,
                    //     ),
                    //     decoration: BoxDecoration(
                    //       color: Colors.blueAccent,
                    //       borderRadius: BorderRadius.circular(20),
                    //     ),
                    //     child: const Text(
                    //       "Recommended",
                    //       style: TextStyle(
                    //         fontSize: 12,
                    //         color: Colors.white,
                    //         fontWeight: FontWeight.w500,
                    //       ),
                    //       textAlign: TextAlign.center,
                    //     ),
                    //   ),
                    // )
                  ],
                )
            ),
          );
        }),
      ],
    );
  }
}
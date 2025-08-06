import 'dart:convert';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/checkout/controller/checkout_controller.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/widgets/checkout_delivery_option_card.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../cart/controller/cart_controller.dart';
import '../../../order/controller/payment_controller.dart';
import '../widgets/checkout_delivery_address_card.dart';
import '../widgets/checkout_payment_method_card.dart';
import '../widgets/checkout_price_details_card.dart';
import '../widgets/checkout_shopping_card.dart';
import '../../../../../controllers/user_controller.dart';
import '../../../../../data/models/address_model.dart';

class CheckoutScreen extends StatelessWidget {
  static const String routeName = '/checkout';
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = Get.put(OrderController());
    final cartController = Get.put(CartController());
    final userController = UserController.instance;

    // Use an Rx to track address changes
    Rx<AddressModel> userState = Rx<AddressModel>(
      userController.user.value.address.firstWhere(
          (address) => address.isDefault == true,
          orElse: () => AddressModel.empty()),
    );

    cartController.fetchAndApplyTax(userState.value.state);
    // cartController.calculateShippingFee(storeAddress, userState.value);

    final spacing = Container(
      height: height * 0.02,
      color: AppColor.scaffoldBg,
    );

    return Obx(() {
      return Scaffold(
        appBar: const MyAppBar(text: "Order Summary"),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address
              const CheckoutDeliveryAddressCard(),
              // Shopping list
              spacing,
              const CheckoutDeliveryShoppingListCard(),
              // Delivery option
              spacing,
              const CheckoutDeliveryDeliveryOptionsCard(),
              spacing,
              const CheckoutPriceDetailsCard(),
              spacing,
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.01,
            ),
            child: SizedBox(
              height: height * 0.065,
              child: CustomButton(
                text:
                    "Place Order ${cartController.cartItems.isNotEmpty ? "(${cartController.cartItems.length})" : ""}",
                onTap: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => AeropayPaymentPage(),
                  //   ),
                  // );

                   orderController.paymentSuccess();
                  cartController.updateCart();
                  cartController.cartItems.refresh();
                   cartController.loadCartItems();
                   orderController.placeOrder();
                },
              ),
            ),
          ),
        ),
      );
    });
  }
}

class AeropayPaymentPage extends StatefulWidget {
  const AeropayPaymentPage({Key? key}) : super(key: key);

  @override
  State<AeropayPaymentPage> createState() => _AeropayPaymentPageState();
}

class _AeropayPaymentPageState extends State<AeropayPaymentPage> {
  late final WebViewController _controller;

  static const String environment = 'sandbox'; // Adjust for 'production'
  static const String aeropayLocation = '772afc89ec'; // Your actual location key

  String get htmlContent => '''
  <!DOCTYPE html>
  <html>
    <head>
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <script src="https://sdk.aeropay.com/ap/aeropay.js"></script>
    </head>
    <body>
      <div id="aeropay-button-container" style="margin-top:40px; text-align:center;"></div>

      <button onclick="window.FlutterJS.postMessage('basic-test')"
        style="margin:20px; padding:10px 20px; font-size:16px;">
        Basic Test
      </button>
         
      <script>
        console.log('Window onload fired');

        document.addEventListener('DOMContentLoaded', function() {
          const container = document.getElementById('aeropay-button-container');
          if (container) {
            container.addEventListener('click', function() {
              console.log('Aeropay button was clicked!');
            });
          }
        });

        window.onload = function() {
          console.log('Checking AeroPay SDK:', !!window.AeroPay);
          if (!window.AeroPay) {
            console.error('Aeropay SDK not loaded');
            window.FlutterJS.postMessage(JSON.stringify({ event: 'error', data: 'Aeropay SDK not loaded' }));
            return;
          }
          console.log('Initializing AeroPay');
          window.AeroPay.init({ env: '$environment' });

          var ap = window.AeroPay.button({
            location: "$aeropayLocation",
            type: 'checkout',
   
            onEvent: function(event) {
              console.log('Aeropay event:', event);
              window.FlutterJS.postMessage(JSON.stringify({ event: 'event', data: event }));
            },
            onSuccess: function(result) {
              console.log('Aeropay payment success:', result);
              window.FlutterJS.postMessage(JSON.stringify({ event: 'success', data: result }));
              
            },
            onError: function(error) {
              console.log('Aeropay payment error:', error);
              window.FlutterJS.postMessage(JSON.stringify({ event: 'error', data: error }));
            }
          });

          ap.render('aeropay-button-container');
          console.log('Aeropay button rendered');
        };
      </script>
    </body>
  </html>
  ''';

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000)) // transparent bg
      ..addJavaScriptChannel(
        'FlutterJS',
        onMessageReceived: (JavaScriptMessage message) {
          _handleJsMessage(message.message);
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {},
          onPageFinished: (_) {},
          onWebResourceError: (e) {
            debugPrint('Web resource error: ${e.description}');
          },
        ),
      )
      ..loadHtmlString(htmlContent);
  }

  void _handleJsMessage(String message) {
    if (message == 'basic-test') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('🧪 JavaScript communication working!')),
      );
      return;
    }

    try {
      final Map<String, dynamic> data = jsonDecode(message);
      if (data['event'] == 'success') {
        // Payment succeeded - handle transaction details here
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Payment Successful!')),
        );
        debugPrint('Payment success data: ${data['data']}');
        // You can navigate, update UI, or call backend with this data
      } else if (data['event'] == 'error') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Payment Failed: ${data['data']}')),
        );
        debugPrint('Payment error data: ${data['data']}');
      } else {
        debugPrint('Unknown message from JS: $message');
      }
    } catch (e) {
      debugPrint('Error parsing JS message: $e\nMessage: $message');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aeropay Payment')),
      body: WebViewWidget(controller: _controller),
    );
  }
}


import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/datasources/local/storage_utility.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/helper/debouncing.dart';
import 'package:tree_blazz_01/utils/popups/warning_popup.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find<CartController>();
  final productController = Get.put(ProductController());

  CartController() {
    loadCartItems();
  }

  // -- Variables
  RxInt noOfCartItems = 0.obs;
  RxDouble totalCartAmount = 0.0.obs;
  RxInt productQuantityInCart = 0.obs;
  RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  RxDouble orderTax = 0.0.obs;
  RxDouble orderDiscount = 0.0.obs;
  RxDouble orderShipping = 0.0.obs;
  RxDouble orderTotal = 0.0.obs;
  RxBool isPromoCodeApplied = false.obs;
  RxBool isPromoCodeLoading = false.obs;
  final promoController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  // Debounce duration
  final _debouncer = AppDebouncer(milliseconds: 1000);


  // Future<void> fetchAndApplyTaxForAddress(String fullAddress) async {
  //   print("Full address: $fullAddress");
  //   String state = extractStateFromAddress(fullAddress);
  //   print("Extracted state: $state and full address: ${fullAddress}");
  //   if (state.isNotEmpty) {
  //     await fetchAndApplyTax(state); // Fetch and apply tax based on the state
  //   } else {
  //     // Handle case where the state could not be extracted
  //     print("State not found in the address.");
  //   }
  // }

  // Future<void> fetchAndApplyTax(String state) async {
  //   // Your existing fetch logic for state tax rate
  //   try {
  //     print("State: $state");
  //     final taxSnapshot = await FirebaseFirestore.instance
  //         .collection('StateTaxRates')
  //         .doc(state)
  //         .get();
  //
  //     if (taxSnapshot.exists) {
  //       final taxData = taxSnapshot.data();
  //       double taxRate = taxData?['taxRate'] ?? 0.0;
  //       applyTaxToTotal(taxRate); // Apply the fetched tax rate
  //
  //       print("Tax rate for $state: $taxRate ${taxData}");
  //     } else {
  //       applyTaxToTotal(0.0); // Apply default tax rate if state not found
  //     }
  //   } catch (e) {
  //     print('Error fetching tax data: $e');
  //     applyTaxToTotal(0.0); // Apply default tax rate in case of error
  //   }
  // }

  @override
  void onInit() {
    super.onInit();


  }

  Future<void> fetchAndApplyTax(String stateInput) async {
    final firestore = FirebaseFirestore.instance;
    final normalizedState = _normalizeStateName(stateInput.trim());

    print("🔍 Checking Firestore for state: '$normalizedState'");

    try {
      // Try to match by document ID (full name)
      final docSnapshot = await firestore
          .collection('StateTaxRates')
          .doc(normalizedState)
          .get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data()!;
        final taxRate = (data['taxRate'] ?? 0.0).toDouble();
        print("✅ Matched by document ID. Rate: $taxRate");
        applyTaxToTotal(taxRate);
        return;
      }

      // Fallback: try matching by 'stateCode'
      final querySnapshot = await firestore
          .collection('StateTaxRates')
          .where('stateCode', isEqualTo: normalizedState.toUpperCase())
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data();
        final taxRate = (data['taxRate'] ?? 0.0).toDouble();
        print("✅ Matched by 'stateCode'. Rate: $taxRate");
        applyTaxToTotal(taxRate);
        return;
      }

      // No match found
      print("❌ No tax data found for: $normalizedState");
      applyTaxToTotal(0.0);
    } catch (e) {
      print('🚨 Error fetching tax data: $e');
      applyTaxToTotal(0.0);
    }
  }


  /// Removes suffixes like "(a)" from state names
  String _normalizeStateName(String name) {
    return name.replaceAll(RegExp(r'\s*\(.*?\)'), '').trim();
  }

  String extractStateFromAddress(String fullAddress) {
    // Split the address into parts using commas as the delimiter
    List<String> addressParts = fullAddress.split(',');

    print("Address parts: ${fullAddress.length} amd addressParts.length");

    // If the address has more than 2 parts, the second-to-last part is the state
    if (addressParts.length > 2) {
      // Trim leading and trailing spaces, and return the second-to-last item
      return addressParts[addressParts.length - 2].trim();
    } else {
      // Return an empty string or some error message if the address doesn't match expected format
      return '';
    }
  }

  void applyTaxToTotal(double taxRate) {
    double calculatedTax = totalCartAmount.value * (taxRate / 100);
    orderTax.value = calculatedTax;
    orderTotal.value = totalCartAmount.value + orderTax.value;
  }

  // Conver Product To CartItemProduct
  CartItemProduct convertProductToCartItemProduct(NewProductModel product) {
    return CartItemProduct(
      id: product.id,
      name: product.name,
      price: product.salePrice > 0.0 ? product.salePrice : product.price,
      availableQuantity: product.availableQuantity,
      thumbnailImg: product.thumbnailImg,
      thcPercentage: product.thcPercentage,
      cbdPercentage: product.cbdPercentage,
      ratingReview: RatingReviewModel.empty(),
      storeName: product.storeName,
      storeId: product.storeId,
    );
  }

  // This function converts a ProductModel in a CartItemModel
  CartItemModel convertProductToCartItem(
    NewProductModel product,
    int quantity,
  ) {
    return CartItemModel(
      product: convertProductToCartItemProduct(product),
      quantity: quantity,
    );
  }

  // Update Cart Values
  void updateCart() {
    updateCartTotal();
    saveCartItems();
    calculateOrderAmount();
    cartItems.refresh();
  }

  // void updateCartTotal() {
  //   double calculatedTotalAmount = 0.0;
  //   int calculatedTotalItems = 0;
  //
  //   for (var item in cartItems) {
  //     calculatedTotalAmount += (item.product.price) * item.quantity.toDouble();
  //     calculatedTotalItems += item.quantity;
  //   }
  //
  //   totalCartAmount.value = calculatedTotalAmount;
  //   noOfCartItems.value = calculatedTotalItems;
  // }

  void updateCartTotal() {
    double calculatedTotalAmount = 0.0;
    int calculatedTotalItems = 0;

    for (var item in cartItems) {
      calculatedTotalAmount += (item.product.price) * item.quantity.toDouble();
      calculatedTotalItems += item.quantity;
    }

    totalCartAmount.value = calculatedTotalAmount;
    noOfCartItems.value = calculatedTotalItems;
  }

  void calculateOrderAmount() {
    final totalAmount = totalCartAmount.value;
    orderTotal.value = totalAmount + orderTax.value;
  }

  void saveCartItems() {
    final cartItemStrings = cartItems.map((e) => e.toJson()).toList();
    AppLocalStorage.instance().saveData('cartItems', cartItemStrings);
  }

  void loadCartItems() {
    final List<dynamic>? cartItemStrings =
        AppLocalStorage.instance().readData<List<dynamic>>('cartItems');
    if (cartItemStrings != null) {
      cartItems.assignAll(cartItemStrings.map(
          (items) => CartItemModel.fromJson(items as Map<String, dynamic>)));
      updateCartTotal();
    }
  }

  int getProductQuantityInCart(String productId) {
    final foundItem = cartItems
        .where((item) => item.product.id == productId)
        .fold(0, (previousValue, element) => previousValue + element.quantity);
    return foundItem;
  }

  void clearCart() {
    productQuantityInCart.value = 0;
    cartItems.clear();
    promoController.clear();
    isPromoCodeApplied.value = false;
    updateCart();
  }

  // Add items in the cart
  void addToCart(NewProductModel product) {
    // Qunatity Check
    if (productQuantityInCart.value == 0) {
      MySnackBar.customToast(message: "Please select quantity");
      return;
    }
    // Out of Stock Check
    if (product.availableQuantity < 1) {
      MySnackBar.showWarning(
        title: "Out of Stock",
        message: "Selected Product is out of stock.",
      );
      return;
    }

    // Check the available quantity of the product
    if (productQuantityInCart.value > product.availableQuantity) {
      MySnackBar.showWarning(
        title: "Out of Stock",
        message: "Only ${product.availableQuantity} items are available.",
      );
      return;
    }

    // Convert the ProductModel to CartItemModel with the given quantity
    final CartItemModel selecetedCartItem = convertProductToCartItem(
      product,
      productQuantityInCart.value,
    );

    // Check if the product is already in the cart
    final index =
        cartItems.indexWhere((element) => element.product.id == product.id);

    if (index >= 0) {
      // This quantity is already added or updated/removed from the assign
      cartItems[index].quantity = selecetedCartItem.quantity;
    } else {
      // Add the product to the cart
      cartItems.add(selecetedCartItem);
    }

    updateCart();
    MySnackBar.customToast(message: "Your Product has been added to the cart.");
  }

  // Add one item to the cart
  void addOneToCart(CartItemModel item) {
    final productQuantityInCart = getProductQuantityInCart(item.product.id);
    final availableQuantity = item.product.availableQuantity;

    // Check the available quantity of the product
    if (productQuantityInCart >= availableQuantity) {
      _debouncer.run(() {
        MySnackBar.showWarning(
          title: "Out of Stock",
          message:
              "Only ${item.product.availableQuantity} items are available.",
        );
      });
      return;
    }

    final index = cartItems
        .indexWhere((element) => element.product.id == item.product.id);
    if (index >= 0) {
      // Increment quantity if the item is already in the cart
      cartItems[index].quantity += 1;
    } else {
      // Otherwise, add the item to the cart
      cartItems.add(item);
    }
    updateCart();
  }

  // Remove one item from the cart
  void removeOneFromCart(CartItemModel item) {
    final index = cartItems
        .indexWhere((element) => element.product.id == item.product.id);
    if (index >= 0) {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
      } else {
        cartItems[index].quantity == 1
            ? removeFromCartDialog(index)
            : cartItems.removeAt(index);
      }
    }
    updateCart();
  }

  // Add No of items in the cart
  void addItemsToCart(CartItemModel item, int quantity) {
    final index = cartItems
        .indexWhere((element) => element.product.id == item.product.id);
    if (index >= 0) {
      // Item already exists in cart, update its quantity
      cartItems[index].quantity += quantity;
    } else {
      // Item not in cart, add it with the provided quantity
      final newItem = CartItemModel(
        product: item.product,
        quantity: quantity,
        rating: item.rating,
        // name: item.name,
        // price: item.price,
        // image: item.image,
        // storeName: item.storeName,
        // storeId: item.storeId,
      );
      cartItems.add(newItem);
    }
    updateCart();
    MySnackBar.customToast(message: "Items added to the cart.");
  }

  void removeFromCartDialog(int index) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return WarningPopup(
          title: "Remove Product",
          message: "Are you sure you want to remove this product?",
          onConfirm: () {
            cartItems.removeAt(index);
            MySnackBar.customToast(message: "Product removed from the cart.");
            // Get.back();
          },
        );
      },
    );
  }

  // -- Initialize already added item's Count in the cart
  void updateAlreadtAddedProductCount(NewProductModel product) {
    productQuantityInCart.value = getProductQuantityInCart(product.id);
  }

  // -- Check if the product is already in the cart
  bool isProductInCart(String productId) {
    final index =
        cartItems.indexWhere((element) => element.product.id == productId);
    return index >= 0;
  }

  // -- Go to Product Detaile Page
  void goToProductDetailePage(String productId) async {
    final product = await productController.fetchProductById(productId);
    productController.goToProductDetail(product);
  }

  // -- Calculate Total Amount, Discount, Shipping, Tax and Total
  // Tax is 5% of the total amount and Shipping is 10% of the total amount and Discount is 10% of the total amount and sum of all of them is total order amount
  // void calculateOrderAmount() {
  //   final totalAmount = totalCartAmount.value;
  //   final tax = totalAmount * 0.05;
  //   final shipping = totalAmount * 0.1;
  //   const discount = 0.0;
  //   final total = totalAmount + tax + shipping - discount;
  //
  //   orderTax.value = tax;
  //   orderShipping.value = shipping;
  //   orderDiscount.value = discount;
  //   orderTotal.value = total;
  //   isPromoCodeApplied.value = false;
  // }

  // -- Move to Checkout screen but check user doc status
  void goToCheckoutScreen(BuildContext context) {
    final user = UserController.instance.user.value;
    final docStatus = user.userDocuments.first.verificationStatus.name;

    if (docStatus == "pending" || docStatus == "rejected") {
      MySnackBar.showSnackbar(
        context: context,
        type: SnackbarType.warning,
        title: "Document Verification",
        message: "docunent verification is pending or rejected.",
      );
    } else {
      context.pushNamedRoute("/checkout");
    }
  }

  // Apply promo code to the order
  void applyPromoCode() async {
    try {
      if (promoController.text.isEmpty) {
        MySnackBar.showWarning(
          title: "Empty Promo Code",
          message: "Please enter a promo code.",
        );
        return;
      }

      isPromoCodeLoading.value = true;

      // Wait for few seconds
      await Future.delayed(const Duration(seconds: 2));
      // Igonore the case of the promo code

      if (promoController.text.toLowerCase() == "DISCOUNT10".toLowerCase()) {
        isPromoCodeApplied.value = true;
        orderDiscount.value = totalCartAmount.value * 0.1;
        orderTax.value = totalCartAmount.value * 0.05;
        orderShipping.value = totalCartAmount.value * 0.1;
        orderTotal.value = totalCartAmount.value +
            orderTax.value +
            orderShipping.value -
            orderDiscount.value;

        MySnackBar.customToast(message: "Promo code applied successfully.");
      } else {
        MySnackBar.showWarning(
          title: "Invalid Promo Code",
          message: "Please enter a valid promo code.",
        );
      }
    } catch (e) {
      MySnackBar.showError(title: "Oh snap!", message: e.toString());
    } finally {
      isPromoCodeLoading.value = false;
    }
  }

  // Remove promo code from the order
  void removePromoCode() {
    promoController.clear();
    isPromoCodeApplied.value = false;
    orderDiscount.value = 0.0;
    orderTotal.value =
        totalCartAmount.value + orderTax.value + orderShipping.value;
    MySnackBar.customToast(message: "Promo code removed successfully.");
  }
}

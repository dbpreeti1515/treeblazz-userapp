import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/datasources/local/storage_utility.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/popups/warning_popup.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find<CartController>();
  final productController = ProductController.instance;

  CartController() {
    loadCartItems();
  }

  // -- Variables
  RxInt noOfCartItems = 0.obs;
  RxDouble totalCartAmount = 0.0.obs;
  RxInt productQuantityInCart = 0.obs;
  RxList<CartItemModel> cartItems = <CartItemModel>[].obs;

  // This function converts a ProductModel in a CartItemModel
  CartItemModel convertProductToCartItem(
    NewProductModel product,
    int quantity,
  ) {
    return CartItemModel(
      productId: product.id,
      name: product.name,
      price: product.salePrice > 0.0 ? product.salePrice : product.price,
      quantity: quantity,
      image: product.thumbnailImg,
      storeName: product.storeName,
    );
  }

  // Update Cart Values
  void updateCart() {
    updateCartTotal();
    saveCartItems();
    cartItems.refresh();
  }

  void updateCartTotal() {
    double calculatedTotalAmount = 0.0;
    int calculatedTotalItems = 0;

    for (var item in cartItems) {
      calculatedTotalAmount += (item.price) * item.quantity.toDouble();
      calculatedTotalItems += item.quantity;
    }

    totalCartAmount.value = calculatedTotalAmount;
    noOfCartItems.value = calculatedTotalItems;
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
        .where((item) => item.productId == productId)
        .fold(0, (previousValue, element) => previousValue + element.quantity);
    return foundItem;
  }

  void clearCart() {
    productQuantityInCart.value = 0;
    cartItems.clear();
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

    // Convert the ProductModel to CartItemModel with the given quantity
    final CartItemModel selecetedCartItem = convertProductToCartItem(
      product,
      productQuantityInCart.value,
    );

    // Check if the product is already in the cart
    final index =
        cartItems.indexWhere((element) => element.productId == product.id);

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

  //
  void addOneToCart(CartItemModel item) {
    final index =
        cartItems.indexWhere((element) => element.productId == item.productId);
    if (index >= 0) {
      cartItems[index].quantity += 1;
    } else {
      cartItems.add(item);
    }
    updateCart();
  }

  // Remove one item from the cart
  void removeOneFromCart(CartItemModel item) {
    final index =
        cartItems.indexWhere((element) => element.productId == item.productId);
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
    final index =
        cartItems.indexWhere((element) => element.productId == item.productId);
    if (index >= 0) {
      // Item already exists in cart, update its quantity
      cartItems[index].quantity += quantity;
    } else {
      // Item not in cart, add it with the provided quantity
      final newItem = CartItemModel(
        productId: item.productId,
        name: item.name,
        price: item.price,
        quantity: quantity,
        image: item.image,
        storeName: item.storeName,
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
        cartItems.indexWhere((element) => element.productId == productId);
    return index >= 0;
  }

  // -- Go to Product Detaile Page
  void goToProductDetailePage(String productId) async {
    final product = await productController.fetchProductById(productId);
    productController.goToProductDetail(product);
  }
}

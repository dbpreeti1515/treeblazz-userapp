import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  // controllers
  CarouselController carouselController = CarouselController();

  // variables
  final Rx<int> _currentProductPhotoIndex = 0.obs;
  final Rx<int> _productInitialQuantity = 1.obs;

  // getters
  int get currentProductPhotoIndex => _currentProductPhotoIndex.value;
  int get productInitialQuantity => _productInitialQuantity.value;

  // methods
  void onPhotoChanged(int index, CarouselPageChangedReason reason) {
    _currentProductPhotoIndex.value = index;
  }

  void onPhotoDotClicked(int index) {
    carouselController.animateToPage(index);
  }

  void cartQuantityDec() {
    _productInitialQuantity > 1 ? --_productInitialQuantity.value : null;
  }

  void cartQuantityInc() {
    ++_productInitialQuantity.value;
  }
}

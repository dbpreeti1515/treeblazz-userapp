import 'package:flutter/material.dart';

class CartNotifier extends ChangeNotifier {
  // initialization
  int _initialQuantity = 1;

  // getters
  int get initialQuantity => _initialQuantity;

  void cartQuantityDec() {
    _initialQuantity > 1 ? --_initialQuantity : null;
    notifyListeners();
  }

  void cartQuantityInc() {
    ++_initialQuantity;
    notifyListeners();
  }
}

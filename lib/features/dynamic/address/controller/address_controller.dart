import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/simple/list_notifier.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/user_model.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/utils/auto%20address/auto_complete_address.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import 'package:uuid/uuid.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;

  var uuid = Uuid();

  // -- Variables
  TextEditingController addressController = TextEditingController();

  RxString userInput = ''.obs;
  String _sessionToken = '';
  RxList _addressList = [].obs;
  Rx _selectedAddress = ''.obs;

  // -- Getters
  RxList get addressList => _addressList;
  Rx get selectedAddress => _selectedAddress;

  // Add Listener to addressController

  @override
  void onInit() {
    super.onInit();
    addressController.addListener(() {
      _onChange();
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  // OnChange Address Controller
  void _onChange() async {
    //
    if (_sessionToken.isEmpty) _sessionToken = uuid.v4();
    // Auto Adreess Suggestions
    _addressList.value = await AddressAutocomplete.getSuggestions(
      addressController.text,
      _sessionToken,
    );
    // _addressList.first.toString().log("Address List");
  }

  // Set Selected Address
  void setSelectedAddress(String address) {
    address.log("Selected Address");
    _selectedAddress.value = address;
    addressController.text = address;
  }

  // Get Address Cordinates
  Future getAddressCordinates() async {
    if (_selectedAddress.value.isNotEmpty) {
      var addresses = await Utils.getCordinates(_selectedAddress.value);
      final coordinates = addresses.first;
      // _cordinates.value.toString().log("Cordinates");
      return coordinates;
    }
  }

  // On Update Adress Tapped
  void onUpdateAddressTapped() {
    addressController.text = userController.user.value.address[0].address;
    _selectedAddress.value = userController.user.value.address[0].address;
    //  Get.to(() => AddNewAddresScreen());
  }

  // Add Address
  void updateAddress() async {
    try {
      // Check if selected address value is not null
      if (_selectedAddress.value.isEmpty) {
        MySnackBar.showWarning(
          title: "Address Missing",
          message: "Please select address from the suggestions",
        );
        return;
      }

      // Check if address is same as previous
      if (_selectedAddress.value ==
          userController.user.value.address[0].address) {
        MySnackBar.showWarning(
          title: "Address Same",
          message: "Please select different address to update",
        );
        return;
      }

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Get Address Cordinates from the Address
      final coordinates = await getAddressCordinates();

      // Extract City State Country from the Address
      final fullAddress = Utils.extractAddressComponents(
        _selectedAddress.value,
      );

      // Add Address to database
      Map<String, dynamic> data = {
        "address": [
          AddressModel(
            address: _selectedAddress.value,
            city: fullAddress.city,
            state: fullAddress.state,
            country: fullAddress.country,
            latitude: coordinates.latitude,
            longitude: coordinates.longitude,
          ).toJson(),
        ],
      };
      await userRepository.updateSingleField(data);

      // Update the user's name in the controller
      userController.user.value.address = [
        AddressModel(
          address: _selectedAddress.value,
          city: fullAddress.city,
          state: fullAddress.state,
          country: fullAddress.country,
          latitude: coordinates.latitude,
          longitude: coordinates.longitude,
        ),
      ];
      //userController.user.refresh();

      FullScreenLoader.stopLoading(); // Remove Loader

      // Show Success Message
      MySnackBar.showSuccess(
        title: "Address Updated",
        message: "Address has been Updated successfully.",
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(
        title: "Oh snap!",
        message:
            "Something went wrong while updating address. Please try again later.",
      );
    }
  }
}

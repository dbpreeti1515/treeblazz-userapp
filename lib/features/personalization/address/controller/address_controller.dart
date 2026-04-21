import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/personalization/address/view/screens/add_new_address_screen.dart';
import 'package:tree_blazz_01/features/personalization/address/view/screens/edit_address_screen.dart';
import 'package:tree_blazz_01/utils/auto%20address/auto_complete_address.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import 'package:uuid/uuid.dart';

import '../../../shop/cart/controller/cart_controller.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;

  var uuid = const Uuid();

  // -- Variables
  TextEditingController addressController = TextEditingController();
  final userNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  GlobalKey formKey = GlobalKey<FormState>();
  RxString userInput = ''.obs;
  String _sessionToken = '';
  final RxBool _isDefault = false.obs;

  final RxList _addressList = [].obs;
  final Rx<AddressModel> _selectedAddressModel = AddressModel.empty().obs;
  final Rx _selectedAddress = ''.obs;
  final RxInt _selectedIndex = 0.obs;
  final cartController = Get.put(CartController());

  // -- Getters
  RxList get addressList => _addressList;
  Rx get selectedAddress => _selectedAddress;
  Rx<AddressModel> get selectedAddressModel => _selectedAddressModel;
  RxBool get isDefault => _isDefault;
  RxInt get selectedIndex => _selectedIndex;

  // Add Listener to addressController

  @override
  void onInit() {
    super.onInit();
    initialAddressSetup();
    addressController.addListener(() {
      onChange();
    });
  }

  // -- Initial Address Setup
  void initialAddressSetup() {
    final addresses = userController.user.value.address;
    AddressModel userState = UserController.instance.user.value.address
        .firstWhere((address) => address.isDefault == true,
            orElse: () => UserController.instance.user.value.address.isNotEmpty
                ? UserController.instance.user.value.address.first
                : AddressModel.empty());
    if (addresses.isNotEmpty) {
      _selectedAddress.value = userState.address;
      _selectedAddressModel.value = userState;
    }
  }

  // OnChange Address Controller
  void onChange() async {
    //
    if (_sessionToken.isEmpty) _sessionToken = uuid.v4();
    // Auto Adreess Suggestions
    _addressList.value = await AddressAutocomplete.getSuggestions(
      addressController.text,
      _sessionToken,
    );

    // Filter only US addresses from the list
    final filteredAddresses = (_addressList as List)
        .where((address) {
      return isAddressFromUS(address['description']);
    }).toList();
    _addressList.assignAll(filteredAddresses);
    _addressList.toString().log("Address List");
  }

  // Set Selected Address
  // void selectUserAddress(int index) {
  //   final addresses = userController.user.value.address;
  //   addresses[index].log("Selected Address");
  //   _selectedIndex.value = index;
  //   //  _selectedAddress.value = addresses[index].address;
  //   _selectedAddressModel.value = addresses[index];
  //   addressController.text = addresses[index].address;
  //
  //
  // }

  // Set Selected Address for Signup
  void selectGoogleAddress(String address) {
    if (isAddressFromUS(address)) {
      _selectedAddress.value = address;
      addressController.text = address;
      
      // Extract address components and create AddressModel
      final fullAddress = Utils.extractAddressComponents(address);
      final newAddress = AddressModel(
        addressId: '', // Will be generated on submission
        userName: userNameController.text.trim().isNotEmpty 
            ? userNameController.text.trim() 
            : (userController.user.value.userName),
        phoneNumber: phoneNumberController.text.trim().isNotEmpty
            ? phoneNumberController.text.trim()
            : (userController.user.value.phone ?? ''),
        address: address,
        city: fullAddress.city,
        state: fullAddress.state,
        country: fullAddress.country,
        latitude: 0.0,
        longitude: 0.0,
        addressType: AddressType.home,
        isDefault: false,
      );
      
      // Update the selected address model
      _selectedAddressModel.value = newAddress;
    } else {
      MySnackBar.showWarning(
        title: "Invalid Address",
        message: "Only US addresses are allowed.",
      );
    }
  }

  bool isAddressFromUS(String address) {
    // Check if the address contains "USA" or "United States"
    return address.contains('USA') || address.contains('United States');
  }

  void setSelectedIndex(int index) {
    _selectedIndex.value = index;
    _selectedIndex.refresh();
  }

  // Get Address Cordinates
  Future getAddressCordinates() async {
    if (_selectedAddress.value.isNotEmpty) {
      var addresses = await Utils.getCoordinates(_selectedAddress.value);
      final coordinates = addresses.first;
      // _cordinates.value.toString().log("Cordinates");
      return coordinates;
    }
  }

  // On Update Adress Tapped
  void onUpdateAddressTapped(AddressModel address) {
    _selectedAddressModel.value = address;
    userNameController.text = address.userName!;
    phoneNumberController.text = address.phoneNumber!;
    addressController.text = address.address;
    _selectedAddress.value = address.address;
    _isDefault.value = address.isDefault;
    Get.to(() => const EditAddressScreen());
  }

  // On Add Address Tapped
  void onAddAddressTapped() {
    clearAllFields();
    Get.to(() => const AddNewAddresScreen());
  }

  // Clear All Fields
  void clearAllFields() {
    addressController.clear();
    userNameController.clear();
    phoneNumberController.clear();
    _selectedAddressModel.value = AddressModel.empty();
    _isDefault.value = false;
    _selectedAddress.value = '';
  }

  // Add Address
  void addAddress() async {
    try {
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      // Validate form
      if (!(formKey.currentState as FormState).validate()) return;

      // Check if selected address value is not null
      if (_selectedAddress.value.isEmpty) {
        MySnackBar.showWarning(
          title: "Address Missing",
          message: "Please select address from the suggestions",
        );
        return;
      }

      // Check Restricted Location
      final components = Utils.extractAddressComponents(_selectedAddress.value);
      // Remove digits (zip code) and trim to get the state name or code
      final stateCode =
          components.state.replaceAll(RegExp(r'[0-9]'), '').trim();

      if (stateCode.isEmpty) {
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Address Error",
          message: "Could not identify state from address.",
        );
        return;
      }

      final stateQuery = await FirebaseFirestore.instance
          .collection('StateTaxRates')
          .where('stateCode', isEqualTo: stateCode)
          .get();

      final stateDoc = await FirebaseFirestore.instance
          .collection('StateTaxRates')
          .doc(stateCode)
          .get();

      if (stateQuery.docs.isEmpty && !stateDoc.exists) {
        MySnackBar.showWarning(
          title: "Restricted Location",
          message: "This is Restrict Location",
        );
        return;
      }

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing...",
        AppImages.loadingAnimation,
      );

      // Get Address Cordinates from the Address
      final coordinates = await getAddressCordinates();

      // Extract City State Country from the Address
      final fullAddress = Utils.extractAddressComponents(
        _selectedAddress.value,
      );

      // Create Address Model
      final newAddress = AddressModel(
        addressId: const Uuid().v4(),
        userName: userNameController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        address: _selectedAddress.value,
        city: fullAddress.city,
        state: fullAddress.state,
        country: fullAddress.country,
        latitude: coordinates.latitude,
        longitude: coordinates.longitude,
        addressType: AddressType.home,
        isDefault: _isDefault.value,
      );

      // -- Log of new address data
      newAddress.toString().log("New Address Data : Address Controller");

      final addresses = userController.user.value.address;

      // Update all addresses setting them to not be default except the one to be set
      if (_isDefault.value) {
        for (var address in addresses) {
          address.isDefault = address.addressId == newAddress.addressId;
        }
      }

      // Parsing the addresses to json
      List<Map<String, dynamic>> updatedAddresses =
          addresses.map((address) => address.toJson()).toList();
      updatedAddresses.insert(0, newAddress.toJson());

      final data = {"address": updatedAddresses};

      // Adding New Address to the database
      await userRepository.updateSingleField(data);

      // Update the user's name in the controller
      userController.user.value.address.insert(0, newAddress);
      userController.user.refresh();
      print(userController.user.value.address);

      // Clear All Fields
      clearAllFields();
      FullScreenLoader.stopLoading(); // Remove Loader

      // Show Success Message
      MySnackBar.showSuccess(
        title: "Address Added",
        message: "Address has been Added successfully.",
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(
        title: "Oh snap!",
        message:
            "Something went wrong while adding address. Please try again later.",
      );
    }
  }

  // Update Address
  void updateAddress() async {
    try {
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      // Validate form
      if (!(formKey.currentState as FormState).validate()) return;

      // Check if selected address value is not null
      if (_selectedAddress.value.isEmpty) {
        MySnackBar.showWarning(
          title: "Address Missing",
          message: "Please select address from the suggestions",
        );
        return;
      }

      // Check Restricted Location
      final components = Utils.extractAddressComponents(_selectedAddress.value);
      // Remove digits (zip code) and trim to get the state name or code
      final stateCode =
          components.state.replaceAll(RegExp(r'[0-9]'), '').trim();

      if (stateCode.isEmpty) {
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Address Error",
          message: "Could not identify state from address.",
        );
        return;
      }

      final stateQuery = await FirebaseFirestore.instance
          .collection('StateTaxRates')
          .where('stateCode', isEqualTo: stateCode)
          .get();

      final stateDoc = await FirebaseFirestore.instance
          .collection('StateTaxRates')
          .doc(stateCode)
          .get();

      if (stateQuery.docs.isEmpty && !stateDoc.exists) {
        MySnackBar.showWarning(
          title: "Restricted Location",
          message: "This is Restrict Location",
        );
        return;
      }

      // Check if address is same as previous
      if (_selectedAddress.value ==
              userController.user.value.address[0].address &&
          userNameController.text.trim() ==
              userController.user.value.address[0].userName &&
          phoneNumberController.text.trim() ==
              userController.user.value.address[0].phoneNumber) {
        MySnackBar.showWarning(
          title: "Address Same",
          message: "Please select different address to update",
        );
        return;
      }

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Updating Address...",
        AppImages.loadingAnimation,
      );

      // Get Address Cordinates from the Address
      final coordinates = await getAddressCordinates();

      // Extract City State Country from the Address
      final fullAddress = Utils.extractAddressComponents(
        _selectedAddress.value,
      );

      // Create Address Model
      final updatedAddress = AddressModel(
        addressId: _selectedAddressModel.value.addressId!,
        userName: userNameController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        address: _selectedAddress.value,
        city: fullAddress.city,
        state: fullAddress.state,
        country: fullAddress.country,
        latitude: coordinates.latitude,
        longitude: coordinates.longitude,
        addressType: AddressType.home,
        isDefault: _isDefault.value,
      );

      // -- Log of updated address data
      updatedAddress
          .toString()
          .log("Updating Address Data : Address Controller");

      final adresses = userController.user.value.address;

      // Find and update the specific address from the user's address list
      AddressModel existingAddress = adresses.firstWhere(
          (element) => element.addressId == updatedAddress.addressId);
      int index = adresses.indexOf(existingAddress);
      adresses[index] = updatedAddress;

      if (_isDefault.value) {
        // Update all addresses setting them to not be default except the one to be set
        for (var address in adresses) {
          address.isDefault = address.addressId == updatedAddress.addressId;
        }
      }

      // Parsing the addresses to json
      final updatedAddresses =
          adresses.map((address) => address.toJson()).toList();
      final data = {"address": updatedAddresses};

      // Updating the address in the database
      await userRepository.updateSingleField(data);

      // Updating the user adresees in the controller
      userController.user.value.address[index] = updatedAddress;
      userController.user.refresh();

      // Clear All Fields
      clearAllFields();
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

  void selectUserAddress(int index) {
    final addresses = userController.user.value.address;

    // Mark all as false, only selected one as true
    for (int i = 0; i < addresses.length; i++) {
      addresses[i] = addresses[i].copyWith(isDefault: i == index);
    }

    // Update controller state
    _selectedIndex.value = index;
    _selectedAddressModel.value = addresses[index];
    addressController.text = addresses[index].address;

    // Update user model (if using Rx or GetX)
    userController.user.update((user) {
      user!.address = addresses;
    });

    // Push entire updated address list to Firestore
    userRepository.updateSingleField({
      "address": addresses.map((e) => e.toJson()).toList(),
    });
    Rx<AddressModel> userState = Rx<AddressModel>(
      userController.user.value.address.firstWhere(
          (address) => address.isDefault == true,
          orElse: () => AddressModel.empty()),
    );
    cartController.fetchAndApplyTax(userState.value.state);
  }

  // Delete Address
  void deleteAddress() async {
    try {
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      // Check the length of the address list
      if (userController.user.value.address.length == 1) {
        MySnackBar.showWarning(
          title: "Address Deletion Failed",
          message: "You can't delete the last address",
        );
        return;
      }

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Deleting Address...",
        AppImages.loadingAnimation,
      );

      // Update the address in the user's address list
      // Find and remove the specific address from the user's address list
      // userController.user.value.address.removeWhere((element) =>
      //     element.addressId == _selectedAddressModel.value.addressId);
      final addresses = userController.user.value.address;

      AddressModel existingAddress = addresses.firstWhere((element) =>
          element.addressId == _selectedAddressModel.value.addressId);
      int index = addresses.indexOf(existingAddress);
      addresses.removeAt(index);

      // Parsing the addresses to json
      final updatedAddresses =
          addresses.map((address) => address.toJson()).toList();
      final data = {"address": updatedAddresses};

      // Deleting the address from the database
      await userRepository.updateSingleField(data);

      // Updating the user adresees in the controller
      userController.user.refresh();

      // Clear All Fields
      clearAllFields();

      FullScreenLoader.stopLoading(); // Remove Loader

      // Show Success Message
      MySnackBar.showSuccess(
        title: "Address Deleted",
        message: "Address has been Deleted successfully.",
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(
        title: "Oh snap!",
        message:
            "Something went wrong while deleting address. Please try again later.",
      );
    }
  }
}

import 'package:tree_blazz_01/utils/constant/enum.dart';

class AddressModel {
  String? addressId;
  String? userName;
  String? phoneNumber;
  String address;
  String city;
  String state;
  String country;
  num latitude;
  num longitude;
  AddressType addressType;
  bool isDefault;

  AddressModel({
    this.addressId,
    this.userName,
    this.phoneNumber,
    required this.address,
    this.city = '',
    this.state = '',
    this.country = '',
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.addressType = AddressType.home,
    this.isDefault = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'addressId': addressId,
      'userName': userName,
      'phoneNumber': phoneNumber,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'addressType': addressType.toString().split('.').last,
      'isDefault': isDefault,
    };
  }

  // from json
  static AddressModel fromJson(Map<String, dynamic> json) => AddressModel(
        addressId: json['addressId'] ?? '',
        userName: json['userName'] ?? '',
        phoneNumber: json['phoneNumber'] ?? '',
        address: json['address'] ?? '',
        city: json['city'] ?? '',
        state: json['state'] ?? '',
        country: json['country'] ?? '',
        latitude: json['latitude'] ?? 0.0,
        longitude: json['longitude'] ?? 0.0,
        addressType: AddressType.values.firstWhere(
          (element) =>
              element.toString() == 'AddressType.${json['addressType']}',
          orElse: () => AddressType.home,
        ),
        isDefault: json['isDefault'] ?? false,
      );

  static AddressModel empty() => AddressModel(
        addressId: '',
        userName: '',
        phoneNumber: '',
        address: '',
        city: '',
        state: '',
        country: '',
        latitude: 0.0,
        longitude: 0.0,
        addressType: AddressType.home,
        isDefault: false,
      );

  // toString
  @override
  String toString() {
    return 'AddressModel(addressId: $addressId, userName: $userName, phoneNumber: $phoneNumber, address: $address, city: $city, state: $state, country: $country, latitude: $latitude, longitude: $longitude, addressType: $addressType, isDefault: $isDefault)';
  }
}

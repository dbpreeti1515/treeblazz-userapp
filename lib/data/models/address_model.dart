class AddressModel {
  String address;
  String city;
  String state;
  String country;
  num latitude;
  num longitude;

  AddressModel({
    required this.address,
    this.city = '',
    this.state = '',
    this.country = '',
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // from json
  static AddressModel fromJson(Map<String, dynamic> json) => AddressModel(
        address: json['address'] ?? '',
        city: json['city'] ?? '',
        state: json['state'] ?? '',
        country: json['country'] ?? '',
        latitude: json['latitude'] ?? 0.0,
        longitude: json['longitude'] ?? 0.0,
      );

  static AddressModel empty() => AddressModel(
        address: '',
        city: '',
        state: '',
        country: '',
        latitude: 0.0,
        longitude: 0.0,
      );
}

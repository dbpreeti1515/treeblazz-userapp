class VehicleInfoModel {
  String? vehicleType;
  String? vehicleName;
  String? registrationNumber;
  String? vehicleInsuranceNumber;
  String? vehicleNumberPlate;
  String? licenseExpiryDate;
  String? registrationExpiryDate;
  String? insuranceExpiryDate;
  String? licenseNumber; // New field added for License Number

  VehicleInfoModel({
    this.vehicleType,
    this.vehicleName,
    this.registrationNumber,
    this.vehicleInsuranceNumber,
    this.vehicleNumberPlate,
    this.licenseExpiryDate,
    this.registrationExpiryDate,
    this.insuranceExpiryDate,
    this.licenseNumber, // New field added to constructor
  });

  VehicleInfoModel.fromJson(Map<String, dynamic> json) {
    vehicleType = json['vehicleType'];
    vehicleName = json['vehicleName'];
    registrationNumber = json['registrationNumber'];
    vehicleInsuranceNumber = json['vehicleInsuranceNumber'];
    vehicleNumberPlate = json['vehicleNumberPlate'];
    licenseExpiryDate = json['licenseExpiryDate'];
    registrationExpiryDate = json['registrationExpiryDate'];
    insuranceExpiryDate = json['insuranceExpiryDate'];
    licenseNumber = json['licenseNumber']; // New field added for license number
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vehicleType'] = vehicleType;
    data['vehicleName'] = vehicleName;
    data['registrationNumber'] = registrationNumber;
    data['vehicleInsuranceNumber'] = vehicleInsuranceNumber;
    data['vehicleNumberPlate'] = vehicleNumberPlate;
    data['licenseExpiryDate'] = licenseExpiryDate;
    data['registrationExpiryDate'] = registrationExpiryDate;
    data['insuranceExpiryDate'] = insuranceExpiryDate;
    data['licenseNumber'] = licenseNumber; // Added to toJson method
    return data;
  }

  // Factory method to generate dummy data
  factory VehicleInfoModel.dummy() {
    return VehicleInfoModel(
      vehicleType: 'Car',
      vehicleName: 'Toyota Corolla',
      registrationNumber: 'AB123CD',
      vehicleInsuranceNumber: 'INS-456789',
      vehicleNumberPlate: 'XYZ-7890',
      licenseExpiryDate: '2025-12-31',
      registrationExpiryDate: '2026-06-30',
      insuranceExpiryDate: '2025-06-30',
      licenseNumber: 'LIC-987654', // Adding dummy license number
    );
  }

  // Factory method to generate empty data
  factory VehicleInfoModel.empty() {
    return VehicleInfoModel(
      vehicleType: '',
      vehicleName: '',
      registrationNumber: '',
      vehicleInsuranceNumber: '',
      vehicleNumberPlate: '',
      licenseExpiryDate: '',
      registrationExpiryDate: '',
      insuranceExpiryDate: '',
      licenseNumber: '', // Adding empty string for license number
    );
  }
}

import 'rating_review_model.dart';
import 'vechicle_info_model.dart';

class OrderDeliveryDriverModel {
  final String id;
  final String userName;
  final String email;
  final int phoneNumber;
  final String? profilePicture;
  final double? latitude;
  final double? longitude;
  final VehicleInfoModel vehicleInfoModel;
  final double? averageRating;
  final int companyId;
  final RatingReviewModel review;

  OrderDeliveryDriverModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.phoneNumber,
    required this.profilePicture,
    required this.latitude,
    required this.longitude,
    required this.vehicleInfoModel,
    required this.averageRating,
    required this.companyId,
    required this.review,
  });
}

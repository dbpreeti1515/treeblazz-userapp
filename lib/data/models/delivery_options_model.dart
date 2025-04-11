
import 'package:tree_blazz_01/utils/constant/enum.dart';

class DeliveryOptionModel {
  final DeliveryOption deliveryOption;
  final String deliveryTime;
  final String deliveryDate;

  DeliveryOptionModel({
    required this.deliveryOption,
    required this.deliveryTime,
    required this.deliveryDate,
  });

  // Empty Delivery Option Model
  static DeliveryOptionModel empty() => DeliveryOptionModel(
    deliveryOption: DeliveryOption.now,
    deliveryTime: '',
    deliveryDate: '',
  );

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'deliveryOption':
      deliveryOption == DeliveryOption.now ? 'now' : 'schedule',
      'deliveryTime': deliveryTime,
      'deliveryDate': deliveryDate,
    };
  }

  // fromJson with null-safety
  factory DeliveryOptionModel.fromJson(Map<String, dynamic>? data) {
    if (data == null) return DeliveryOptionModel.empty();

    return DeliveryOptionModel(
      deliveryOption: data['deliveryOption'] == 'schedule'
          ? DeliveryOption.schedule
          : DeliveryOption.now,
      deliveryTime: data['deliveryTime']?.toString() ?? '',
      deliveryDate: data['deliveryDate']?.toString() ?? '',
    );
  }

  // toString
  @override
  String toString() {
    return 'DeliveryOptionModel(deliveryOption: $deliveryOption, deliveryTime: $deliveryTime, deliveryDate: $deliveryDate)';
  }
}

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

  // fromJson
  factory DeliveryOptionModel.fromJson(Map<String, dynamic> data) {
    return DeliveryOptionModel(
      deliveryOption: data['deliveryOption'] == 'now'
          ? DeliveryOption.now
          : DeliveryOption.schedule,
      deliveryTime: data['deliveryTime'],
      deliveryDate: data['deliveryDate'],
    );
  }

  // toString
  @override
  String toString() {
    return 'DeliveryOptionModel( deliveryOption: $deliveryOption, deliveryTime: $deliveryTime, deliveryDate: $deliveryDate)';
  }
}

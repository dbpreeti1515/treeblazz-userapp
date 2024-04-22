import 'package:tree_blazz_01/utils/constant/enum.dart';

class DeliveryOptionModel {
  final DeliveryOption deliveryOption;
  final String deliveryTime;

  DeliveryOptionModel({
    required this.deliveryOption,
    required this.deliveryTime,
  });

  // Empty Delivery Option Model
  static DeliveryOptionModel empty() => DeliveryOptionModel(
        deliveryOption: DeliveryOption.now,
        deliveryTime: '',
      );

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'deliveryOption':
          deliveryOption == DeliveryOption.now ? 'now' : 'schedule',
      'deliveryTime': deliveryTime,
    };
  }

  // fromJson
  factory DeliveryOptionModel.fromJson(Map<String, dynamic> data) {
    return DeliveryOptionModel(
      deliveryOption: data['deliveryOption'] == 'now'
          ? DeliveryOption.now
          : DeliveryOption.schedule,
      deliveryTime: data['deliveryTime'],
    );
  }
  // toString
  @override
  String toString() {
    return 'DeliveryOptionModel( deliveryOption: $deliveryOption, deliveryTime: $deliveryTime)';
  }
}

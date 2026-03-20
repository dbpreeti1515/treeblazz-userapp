enum PaymentMode { paySwifter }

// -- Address Type Enum
enum AddressType { home, work, other }

enum ProductCategories {
  cannabis,
  vegitable,
  personalCare,
  homeCare,
  drinks,
}

enum NewCatagories {
  other,
  cannabisLuxury,
  medicinalDispensary,
  cannabisBakery,
  cannabisLounges,
  recreationalDispensary,
  casual,
  ediblesStore,
  oilsAndInfusedProducts,
}

enum ProductTags {
  capsules,
  extract,
  cbd,
  cbdCreams,
  flowers,
  preRolls,
  vaporizers,
  concentrates,
  edibles,
  tinctures,
  topicals,
  clones,
  accessories,
  apparel,
  infusedOils,
  gummies,
  tea,
}

enum OrderStatus {
  placed,
  processed,
  packed,
  outForDelivery,
  driverAssigned,
  delivered,
  cancelledByUser,
  cancelledBySeller,
  returned,
  refunded,
}


enum PaymentFlowType {
  newUser, // First‑time user creates and links a bank
  networkUser, // Existing Aeropay user found, requires MFA/confirmUser
  returningUser, // Returning user pays with a previously linked bank
}
// enum OrderStatus {
//   readyForPickup, // Order is ready for pickup by the driver --> show order to delivery company
//   outForPickup,
//   pickedUpByDriver, // Order picked up by the driver from the partner

//   // Driver app statuses
//   outForDelivery, // Driver is en route for delivery
//   delivered, // Order has been delivered by the driver
// }

// enum OrderStatus {
//   pending,
//   order, // Placed
//   shipped, // Ready for Pickup
//   outOfDelivery, // pickedUpByDriver  Out for Delivery
//   delivered,
//   cancelled,
//   rate
// }

// enum NewOrderStatus {
//   /// Order placed
//   /// [0]
//   placed,

//   /// Order perparing by seller
//   /// Order is ready to pickup by driver
//   /// [1]
//   readyForPickup,

//   /// order is accepted by driver
//   /// driver is on the way to pick order
//   /// [2]
//   outForPickup,

//   /// order picked by driver form seller
//   /// [3]
//   pickedUpByDriver,

//   /// on the way to deliver the order to buyer
//   /// [4]
//   outForDelivery,

//   /// order delivered
//   /// [5]
//   delivered,

//   /// order cancelled by user
//   /// [6]
//   cancelled,
// }

enum DeliveryOption { now, schedule }

enum HttpMethod {
  get,
  post,
  put,
  delete,
}

enum NewOrderStatus {
  placed,
  processed,
  packed,
  shipped,
  outForDelivery,
  delivered,
  cancelledByUser,
  cancelledBySeller,
  returned,
  refunded,
}
enum Role {
  user,
  admin,
  driver,
  partner,
  deliveryCompany,
}

// Extension to convert enum to string and vice versa
extension RoleExtension on Role {
  String get name => toString().split('.').last;

  static Role fromString(String roleString) {
    return Role.values.firstWhere(
          (role) => role.name == roleString,
      orElse: () => Role.user, // Default to 'user' if no match is found
    );
  }
}


// User App
// Order placed, Driver assigned, Order picked Up, Out for delivery, Delivered, Cancelled

// Seller App
// new order recived, awaiting pickup, order picked up, out for delivery, completed, cancelled.

// Delivery Company
//  Waiting for Driver Assignment, Driver Assigned, Order Picked up, out for delivery, completed.

// Driver 
// new order, order picked up, On the Way, Delivered. 
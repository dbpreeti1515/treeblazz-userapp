class RatingReviewModel {
  final String userId;
  final String userName;
  final String orderId;
  final String userImage;
  final String review;
  final String rating;
  final String date;

  RatingReviewModel({
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.orderId,
    required this.review,
    required this.rating,
    required this.date,
  });

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'orderId': orderId,
      'review': review,
      'rating': rating,
      'date': date,
    };
  }

  // static function to create an empty cart model
  static RatingReviewModel empty() => RatingReviewModel(
        userId: '',
        userName: '',
        userImage: '',
        orderId: '',
        review: '',
        rating: '',
        date: "",
      );

  // to convert json data to RatingReviewModel
  factory RatingReviewModel.fromJson(Map<String, dynamic> json) {
    // check for this condition type 'String' is not a subtype of type 'Map<String, dynamic>'

    return RatingReviewModel(
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      orderId: json['orderId'] ?? '',
      review: json['review'] ?? '',
      rating: json['rating'] ?? '',
      date: json['date'] ?? '',
    );
  }

  // toString Method
  @override
  String toString() {
    return 'RatingReviewModel{userId: $userId, userName: $userName, userImage: $userImage, orderId: $orderId, review: $review, rating: $rating, date: $date}';
  }
}

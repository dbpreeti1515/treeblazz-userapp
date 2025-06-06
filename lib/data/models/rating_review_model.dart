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

  RatingReviewModel copyWith({
    String? userId,
    String? userName,
    String? userImage,
    String? orderId,
    String? review,
    String? rating,
    String? date,
  }) {
    return RatingReviewModel(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      orderId: orderId ?? this.orderId,
      review: review ?? this.review,
      rating: rating ?? this.rating,
      date: date ?? this.date,
    );
  }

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

  factory RatingReviewModel.fromJson(Map<String, dynamic> json) {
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

  static RatingReviewModel empty() => RatingReviewModel(
    userId: '',
    userName: '',
    userImage: '',
    orderId: '',
    review: '',
    rating: '',
    date: '',
  );
}


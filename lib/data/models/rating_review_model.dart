// class RatingReviewModel {
//   final String id;
//   final String subjectId; //Product, Driver, Store
//   final String userId;
//   final String review;
//   final double rating;
//   final DateTime date;

//   RatingReviewModel({
//     required this.id,
//     required this.subjectId,
//     required this.userId,
//     required this.review,
//     required this.rating,
//     required this.date,
//   });

//   // toJson
//   Map<String, dynamic> toJson() {
//     return {
//       'subjectId': subjectId,
//       'userId': userId,
//       'review': review,
//       'rating': rating,
//       'date': date,
//     };
//   }

//   // static function to create an empty cart model
//   static RatingReviewModel empty() => RatingReviewModel(
//         id: '',
//         subjectId: '',
//         userId: '',
//         review: '',
//         rating: 0,
//         date: DateTime.now(),
//       );
// }

class RatingReviewModel {
  final String userId;
  final String userName;
  final String userImage;
  final String review;
  final String rating;
  final String date;

  RatingReviewModel({
    required this.userId,
    required this.userName,
    required this.userImage,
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
      review: json['review'] ?? '',
      rating: json['rating'] ?? '',
      date: json['date'] ?? '',
    );
  }

  // toString Method
  @override
  String toString() {
    return 'RatingReviewModel( userId: $userId, userName: $userName, userImage: $userImage, review: $review, rating: $rating, date: $date)';
  }
}

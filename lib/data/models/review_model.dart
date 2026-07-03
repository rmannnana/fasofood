class ReviewModel {
  final String id;
  final String mealId;
  final String orderId;
  final String userId;
  final String userName;
  final int rating;
  final String comment;
  final DateTime date;

  ReviewModel({
    required this.id,
    required this.mealId,
    required this.orderId,
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
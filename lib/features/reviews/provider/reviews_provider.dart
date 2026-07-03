import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../../data/dummy/dummy_data.dart';
import '../../../data/models/review_model.dart';

class ReviewsProvider extends ChangeNotifier {
  final List<ReviewModel> _reviews = List.from(DummyData.reviews);

  List<ReviewModel> get all => List.unmodifiable(_reviews);

  List<ReviewModel> forMeal(String mealId) =>
      _reviews.where((r) => r.mealId == mealId).toList().reversed.toList();

  void addReview({
    required String mealId,
    required String orderId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) {
    _reviews.add(ReviewModel(
      id: const Uuid().v4(),
      mealId: mealId,
      orderId: orderId,
      userId: userId,
      userName: userName,
      rating: rating,
      comment: comment,
      date: DateTime.now(),
    ));
    notifyListeners();
  }
}
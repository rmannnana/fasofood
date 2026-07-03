class MealModel {
  final String id;
  final String cookId;
  final String cookName;
  final String title;
  final String description;
  final String category;
  final String city;
  final double price;
  final String imageUrl;
  bool available;
  final double rating;
  final int reviewsCount;

  MealModel({
    required this.id,
    required this.cookId,
    required this.cookName,
    required this.title,
    required this.description,
    required this.category,
    required this.city,
    required this.price,
    required this.imageUrl,
    this.available = true,
    this.rating = 4.5,
    this.reviewsCount = 0,
  });

  MealModel copyWith({
    String? title,
    String? description,
    String? category,
    String? city,
    double? price,
    String? imageUrl,
    bool? available,
  }) {
    return MealModel(
      id: id,
      cookId: cookId,
      cookName: cookName,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      city: city ?? this.city,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      available: available ?? this.available,
      rating: rating,
      reviewsCount: reviewsCount,
    );
  }
}
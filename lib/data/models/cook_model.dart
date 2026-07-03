class CookModel {
  final String id;
  final String userId;
  final String businessName;
  final String description;
  final String address;
  final String city;
  final String photoUrl;
  final double rating;

  CookModel({
    required this.id,
    required this.userId,
    required this.businessName,
    required this.description,
    required this.address,
    required this.city,
    this.photoUrl = 'assets/avatars/default_cook.png',
    this.rating = 4.5,
  });
}
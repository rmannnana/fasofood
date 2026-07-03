import 'meal_model.dart';

class CartItemModel {
  final MealModel meal;
  int quantity;

  CartItemModel({required this.meal, this.quantity = 1});

  double get subtotal => meal.price * quantity;
}
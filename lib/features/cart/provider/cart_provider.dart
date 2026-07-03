import 'package:flutter/foundation.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/meal_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get total => _items.fold(0, (sum, item) => sum + item.subtotal);
  bool get isEmpty => _items.isEmpty;

  void addMeal(MealModel meal, {int quantity = 1}) {
    final index = _items.indexWhere((item) => item.meal.id == meal.id);
    if (index != -1) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartItemModel(meal: meal, quantity: quantity));
    }
    notifyListeners();
  }

  void removeItem(String mealId) {
    _items.removeWhere((item) => item.meal.id == mealId);
    notifyListeners();
  }

  void updateQuantity(String mealId, int quantity) {
    final index = _items.indexWhere((item) => item.meal.id == mealId);
    if (index == -1) return;
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index].quantity = quantity;
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
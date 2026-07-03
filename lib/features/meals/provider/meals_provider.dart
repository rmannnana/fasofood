import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../../data/dummy/dummy_data.dart';
import '../../../data/models/meal_model.dart';

class MealsProvider extends ChangeNotifier {
  final List<MealModel> _meals = List.from(DummyData.meals);

  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedCity;
  double? _minPrice;
  double? _maxPrice;

  List<MealModel> get allMeals => List.unmodifiable(_meals);

  List<MealModel> get filteredMeals {
    return _meals.where((meal) {
      final matchesSearch = _searchQuery.isEmpty ||
          meal.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == null || meal.category == _selectedCategory;
      final matchesCity = _selectedCity == null || meal.city == _selectedCity;
      final matchesMin = _minPrice == null || meal.price >= _minPrice!;
      final matchesMax = _maxPrice == null || meal.price <= _maxPrice!;
      return matchesSearch &&
          matchesCategory &&
          matchesCity &&
          matchesMin &&
          matchesMax;
    }).toList();
  }

  List<MealModel> mealsByCook(String cookId) =>
      _meals.where((m) => m.cookId == cookId).toList();

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setCity(String? city) {
    _selectedCity = city;
    notifyListeners();
  }

  void setPriceRange(double? min, double? max) {
    _minPrice = min;
    _maxPrice = max;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = null;
    _selectedCity = null;
    _minPrice = null;
    _maxPrice = null;
    notifyListeners();
  }

  void addMeal(MealModel meal) {
    _meals.insert(0, meal);
    notifyListeners();
  }

  void updateMeal(MealModel updated) {
    final index = _meals.indexWhere((m) => m.id == updated.id);
    if (index != -1) {
      _meals[index] = updated;
      notifyListeners();
    }
  }

  void deleteMeal(String id) {
    _meals.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  String newId() => const Uuid().v4();
}
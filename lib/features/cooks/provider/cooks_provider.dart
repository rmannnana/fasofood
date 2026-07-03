import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../../data/dummy/dummy_data.dart';
import '../../../data/models/cook_model.dart';

class CooksProvider extends ChangeNotifier {
  final List<CookModel> _cooks = List.from(DummyData.cooks);
  CookModel? _myProfile;

  List<CookModel> get all => List.unmodifiable(_cooks);
  CookModel? get myProfile => _myProfile;
  bool get hasProfile => _myProfile != null;

  CookModel? byId(String id) {
    try {
      return _cooks.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  void createMyProfile({
    required String userId,
    required String businessName,
    required String description,
    required String address,
    required String city,
  }) {
    _myProfile = CookModel(
      id: const Uuid().v4(),
      userId: userId,
      businessName: businessName,
      description: description,
      address: address,
      city: city,
    );
    _cooks.add(_myProfile!);
    notifyListeners();
  }
}
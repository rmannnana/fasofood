import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isCook => _currentUser?.role == UserRole.cuisinier;

  void login({required String email, required String password}) {
    // Mode démonstration : aucune requête, on simule un utilisateur.
    _currentUser = UserModel(
      id: const Uuid().v4(),
      firstName: 'Boris',
      lastName: 'Compaoré',
      email: email,
      phone: '+226 70 00 00 00',
      city: 'Ouagadougou',
      role: UserRole.client,
    );
    notifyListeners();
  }

  void register({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String city,
    required UserRole role,
  }) {
    _currentUser = UserModel(
      id: const Uuid().v4(),
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
      city: city,
      role: role,
    );
    notifyListeners();
  }

  void updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? city,
  }) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
      city: city,
    );
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
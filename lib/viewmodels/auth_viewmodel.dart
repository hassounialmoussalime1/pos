import 'package:flutter/material.dart';
import '../data/models/user_model.dart';
import '../data/services/auth_services.dart';

class AuthViewmodel extends ChangeNotifier {
  final AuthServices _authServices = AuthServices();

  UserModel? _user;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading => _isLoading;

  /// تحميل المستخدم المخزن محلياً عند بدء التطبيق
  Future<void> loadUser() async {
    _user = await _authServices.getUserFromPrefs();
    notifyListeners();
  }

  /// تسجيل الدخول
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    UserModel? loggedUser = await _authServices.login(email, password);

    _isLoading = false;

    if (loggedUser != null) {
      _user = loggedUser;
      notifyListeners();
      return true;
    } else {
      notifyListeners();
      return false;
    }
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    await _authServices.logout();
    _user = null;

    _isLoading = false;
    notifyListeners();
  }
}

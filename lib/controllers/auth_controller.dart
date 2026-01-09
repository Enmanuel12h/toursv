import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  String? _email;
  String? _password;

  bool get isLogged => _email != null;

  bool register(String email, String password) {
    _email = email;
    _password = password;
    notifyListeners();
    return true;
  }

  bool login(String email, String password) {
    if (email == _email && password == _password) {
      return true;
    }
    return false;
  }

  void logout() {
    _email = null;
    _password = null;
    notifyListeners();
  }
}

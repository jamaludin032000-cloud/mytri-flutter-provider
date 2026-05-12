import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;

  void login(String phone, String password) {
    if (phone == '089512345678' && password == '12345678') {
      _user = UserModel(
        name: 'Jamaludin',
        phone: phone,
        balance: 50000,
      );
      notifyListeners();
    } else {
      throw Exception('Login gagal');
    }
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}

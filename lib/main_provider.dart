import 'package:flutter/material.dart';
import 'package:flutter_ai_practice/api/api.dart';
import 'package:flutter_ai_practice/model/model.dart';

class UserProvider extends ChangeNotifier {
  List<User> _users = [];
  bool _isloading = false;

  List<User> get users => _users;
  bool get isLoading => _isloading;

  Future<List<User>> getApiUsers({bool showLoader = true}) async {
    print('fetching users...');
    if (showLoader) {
      _isloading = true;
      notifyListeners();
    }

    try {
      _users = await ApiService().getUsers();
    } catch (e) {
      print('خطا در دریافت کاربران: $e');
    } finally {
      _isloading = false;
      notifyListeners();
    }
    return _users;
  }
}

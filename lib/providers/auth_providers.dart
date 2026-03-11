import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:taghyeer_test/core/services/api_services.dart';

class AuthProvider extends ChangeNotifier {
  final box = GetStorage();
  final ApiService api = ApiService();

  bool isLoading = false;
  Map<String, dynamic>? user;

  bool get isLoggedIn => box.hasData("user");

  Future<bool> login(String username, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await api.login(username, password);

      user = response.data;

      box.write("user", response.data);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void loadUser() {
    user = box.read("user");
    notifyListeners();
  }

  void logout() {
    box.remove("user");
    user = null;
    notifyListeners();
  }
}

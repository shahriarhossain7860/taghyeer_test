import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ThemeProvider extends ChangeNotifier {
  final box = GetStorage();

  bool isDark = false;

  ThemeProvider() {
    isDark = box.read("theme") ?? false;
  }

  void toggleTheme() {
    isDark = !isDark;

    box.write("theme", isDark);

    notifyListeners();
  }
}

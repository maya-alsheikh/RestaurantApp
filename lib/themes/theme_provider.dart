import 'package:flutter/material.dart';
import 'package:fullstackapp/themes/dark_mood.dart';
import 'package:fullstackapp/themes/light_mood.dart';

class ThemeProvider with ChangeNotifier{
  ThemeData _themeData = lightMood;

  ThemeData get themeData  => _themeData ;

  bool get isDarkMood => _themeData == darkMood;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();

  }

  void toggleTheme() {
    if (_themeData == lightMood) {
      themeData = darkMood;
    } else {
      themeData = lightMood;
    }

  }


}
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadTheme();
  }

  void setTheme(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.toString().split('.').last);
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeString = prefs.getString(_themeKey);
    if (themeString == 'dark') {
      _themeMode = ThemeMode.dark;
    } else if (themeString == 'light') {
      _themeMode = ThemeMode.light;
    } else {
      _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }
}

// final ThemeData lightTheme = ThemeData(
//   brightness: Brightness.light,
//   primaryColor: Colors.blue, // custom primary
//   scaffoldBackgroundColor: Colors.white, // background color
//   appBarTheme: AppBarTheme(
//     color: Colors.blue, // app bar color
//     foregroundColor: Colors.white, // text/icon color in app bar
//   ),
//   textTheme: const TextTheme(
//     bodyLarge: TextStyle(color: Colors.black),
//     bodyMedium: TextStyle(color: Colors.black87),
//   ),
// );

// final ThemeData darkTheme = ThemeData(
//   brightness: Brightness.dark,
//   primaryColor: Colors.deepPurple,
//   scaffoldBackgroundColor: Colors.black,
//   appBarTheme: const AppBarTheme(
//     color: Colors.deepPurple,
//     foregroundColor: Colors.white,
//   ),
//   textTheme: const TextTheme(
//     bodyLarge: TextStyle(color: Colors.white),
//     bodyMedium: TextStyle(color: Colors.white70),
//   ),
// );

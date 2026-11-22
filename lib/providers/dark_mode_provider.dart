import 'package:material_ui/material_ui.dart';

class Themes extends ChangeNotifier {
  bool isdark = false;
  // Toggle Theme
  void toggleTheme() {
    isdark = !isdark;
    notifyListeners();
  }

  //---------------------------------------------- LightTheme ----------------------------------------------
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    colorScheme: ColorScheme.light(
      primary: Colors.blue,
      secondary: Colors.amber,
    ),
    scaffoldBackgroundColor: Colors.white,
    textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.black)),
  );

  //---------------------------------------------- DarkTheme ------------------------------------------------
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.teal,
    colorScheme: ColorScheme.dark(
      primary: Colors.teal,
      secondary: Colors.orangeAccent,
    ),
    scaffoldBackgroundColor: Colors.black,
    textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.white)),
  );
}

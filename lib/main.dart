import 'package:flutter_application_1/providers/dark_mode_provider.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Themes(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Themes>(
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: value.isdark ? ThemeMode.dark : ThemeMode.light,
          theme:   Themes.lightTheme,
          darkTheme: Themes.darkTheme,
          title: 'Dark/Light Mode',
          home: const HomeScreen(),
        );
      },
    );
  }
}

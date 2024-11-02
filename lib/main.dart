import 'package:flutter/material.dart';
import 'package:hn_tech/routes.dart';
import 'package:hn_tech/widgets/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Pour passer du theme claire au theme sombre
  bool _isDark = false;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: RouteGenerator.pageAccueil,
      onGenerateRoute: RouteGenerator.generateRoute,
      title: 'HN Tech',
      debugShowCheckedModeBanner: false,
      theme: _isDark ? Themes.themeSombre : Themes.themeClair,
      themeMode: ThemeMode.system,
    );
  }
}

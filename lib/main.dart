// lib/main.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_page.dart';
import 'navigation/app_routes.dart';
import 'theme/theme_model.dart';

void main() {
  // Ensure you add the 'images/banner.png' asset to your pubspec.yaml
  // and create a dummy image file for it to run without errors.
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeModel _themeModel = ThemeModel();

  @override
  void initState() {
    super.initState();
    _themeModel.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _themeModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sonix Music App',
      themeMode: _themeModel.themeMode,
      
      // --- Light Theme Definition ---
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.grey[100],
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),
        // Define primary color for light mode buttons/icons
        primaryColor: const Color.fromARGB(255, 150, 60, 245), 
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.purple,
        ).copyWith(
          secondary: const Color.fromARGB(255, 221, 137, 245),
        ),
      ),
      
      // --- Dark Theme Definition ---
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF000000), // Pure Black
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
        // Define primary color for dark mode buttons/icons
        primaryColor: const Color.fromARGB(255, 150, 60, 245), 
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.purple,
        ).copyWith(
          secondary: const Color.fromARGB(255, 221, 137, 245),
          background: const Color(0xFF000000),
        ),
      ),
      
      initialRoute: AppRoutes.home,
      onGenerateRoute: (settings) => AppRoutes.generateRoute(settings, _themeModel),
      home: SonixHomePage(
        isDarkMode: _themeModel.isDarkMode,
        toggleTheme: _themeModel.toggleTheme,
        themeModel: _themeModel,
      ),
    );
  }
}
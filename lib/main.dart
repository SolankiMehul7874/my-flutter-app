import 'package:flutter/material.dart';
import 'package:myapp/loading_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Student Management',
          theme: ThemeData(
            colorScheme:
                ColorScheme.fromSeed(
                  seedColor: const Color(0xFF000080), // Navy Blue
                  brightness: Brightness.light,
                ).copyWith(
                  secondary: const Color.fromARGB(255, 213, 185, 149), // Accent color
                ),
            useMaterial3: true,
            textTheme: ThemeData.light().textTheme,
            scaffoldBackgroundColor: Colors.white, // White background
          ),
          darkTheme: ThemeData(
            colorScheme:
                ColorScheme.fromSeed(
                  seedColor: const Color(
                    0xFF000080,
                  ), // A deep, less vibrant blue
                  brightness: Brightness.dark,
                ).copyWith(
                  primary: const Color(0xFF607D8B), // Blue Grey
                  secondary: const Color(0xFFE57373), // A muted red/orange
                  surface: const Color(0xFF1E1E1E), // Standard dark background
                ),
            useMaterial3: true,
            textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: Colors.grey[400],
              displayColor: Colors.grey[400],
            ),
            scaffoldBackgroundColor: const Color(0xFF121212),
          ),
          themeMode: themeProvider.themeMode,
          debugShowCheckedModeBanner: false,
          home: const LoadingScreen(),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/home_page.dart';

void main() {
  // Inisialisasi GetX
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _appTitle = '🧺 Obral Laundry';

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: _appTitle,
      debugShowCheckedModeBanner: false,

      // Tema Aplikasi
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.blue.shade50,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      // Transisi halaman GetX (biar halus)
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),

      // Halaman awal
      home: HomePage(),
    );
  }
}


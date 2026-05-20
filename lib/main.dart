import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api/game_models.dart';
import 'screens/login_page.dart';
import 'screens/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Hive untuk penyimpanan lokal data objek
  await Hive.initFlutter();
  Hive.registerAdapter(GameModelAdapter());
  await Hive.openBox<GameModel>('libraryBox');

  // Periksa kondisi Session login SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hydra Games',
      theme: ThemeData.dark(),
      home: isLoggedIn ? const MainNavigation() : const LoginScreen(),
    );
  }
}
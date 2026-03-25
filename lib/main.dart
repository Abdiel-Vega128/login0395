import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'login_page.dart';

void main() {
  // Bloqueamos la orientación a vertical para mantener el diseño de lujo
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const ItaApp());
}

class ItaApp extends StatelessWidget {
  const ItaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ITA App',
      theme: ThemeData(
        fontFamily: 'Georgia',
        useMaterial3: true,
        // Forzamos que nada tenga negrita globalmente
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
      home: const LoginPage(),
    );
  }
}
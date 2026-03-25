import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ita_widgets.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B3022),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.white)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('UNIRSE A ITA', style: TextStyle(fontFamily: 'Georgia', fontSize: 24, letterSpacing: 6, color: Colors.white, fontWeight: FontWeight.w400)),
            const SizedBox(height: 50),
            const ItaTextField(label: 'NOMBRE COMPLETO'),
            const SizedBox(height: 20),
            const ItaTextField(label: 'EMAIL'),
            const SizedBox(height: 20),
            const ItaTextField(label: 'PASSWORD', isPassword: true),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC62828), 
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                ),
                onPressed: () => HapticFeedback.lightImpact(),
                child: const Text('Crear Cuenta', style: TextStyle(color: Colors.white, letterSpacing: 3, fontWeight: FontWeight.w400)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Ya tienes una?, Entra ', style: TextStyle(color: Colors.white54, fontSize: 9, letterSpacing: 2)),
            ),
          ],
        ),
      ),
    );
  }
}
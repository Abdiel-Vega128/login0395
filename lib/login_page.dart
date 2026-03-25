import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ita_widgets.dart';
import 'signup_page.dart';
import 'welcome_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B3022), // Verde Bosque
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('ITA', style: TextStyle(fontFamily: 'Georgia', fontSize: 40, letterSpacing: 10, color: Colors.white, fontWeight: FontWeight.w400)),
            const SizedBox(height: 10),
            const Text('ACCESSO CLIENTE', style: TextStyle(fontSize: 10, letterSpacing: 4, color: Colors.white70)),
            const SizedBox(height: 60),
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
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const WelcomePage()));
                },
                child: const Text('ENTRAR', style: TextStyle(color: Colors.white, letterSpacing: 3, fontWeight: FontWeight.w400)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpPage())),
              child: const Text('¿NO TIENES CUENTA? REGISTRATE', style: TextStyle(color: Colors.white54, fontSize: 9, letterSpacing: 2)),
            ),
          ],
        ),
      ),
    );
  }
}
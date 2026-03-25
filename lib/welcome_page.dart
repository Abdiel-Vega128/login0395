import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo decorativo
          Container(color: const Color(0xFF1B3022)),
          // Contenido
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('ITA', style: TextStyle(fontFamily: 'Georgia', color: Colors.white, fontSize: 60, letterSpacing: 15, fontWeight: FontWeight.w400)),
                  const SizedBox(height: 20),
                  const Text('BENVENUTO ALLA TAVOLA', style: TextStyle(color: Colors.white70, letterSpacing: 4, fontSize: 10)),
                  const SizedBox(height: 80),
                  const Text(
                    '"El mejor restaurante del mundo"',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 16, fontStyle: FontStyle.italic, fontFamily: 'Georgia'),
                  ),
                  const SizedBox(height: 60),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white, width: 0.5), 
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      onPressed: () => HapticFeedback.heavyImpact(),
                      child: const Text('COMINCIARE', style: TextStyle(color: Colors.white, letterSpacing: 3, fontWeight: FontWeight.w400)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
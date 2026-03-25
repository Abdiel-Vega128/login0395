import 'package:flutter/material.dart';

class ItaTextField extends StatelessWidget {
  final String label;
  final bool isPassword;

  const ItaTextField({super.key, required this.label, this.isPassword = false});

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isPassword,
      cursorColor: const Color(0xFFC62828), // Rojo Pomodoro
      style: const TextStyle(color: Colors.white, fontSize: 14, letterSpacing: 1.5, fontFamily: 'Georgia'),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white60, fontSize: 11, letterSpacing: 2.0, fontFamily: 'Georgia'),
        enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white24)),
        focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFC62828))),
        floatingLabelStyle: const TextStyle(color: Color(0xFFC62828)),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class AppStyles {
  static const teal = Color(0xFF006C70);
  static const deep = Color(0xFF10484A);
  static const ink = Color(0xFF142F30);
  static const muted = Color(0xFF476364);
  static const paper = Color(0xFFF7F8F3);
  static const mint = Color(0xFFE4F1E9);
  static const honey = Color(0xFFFFDAA9);
  static const line = Color(0xFFD2DEDA);
  static const brand = TextStyle(color: teal, fontSize: 16, fontWeight: FontWeight.w600);
  static const heading = TextStyle(
    color: ink, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -1,
  );

  static InputDecoration input(String label, IconData icon, {String? hint}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: line));
    return InputDecoration(labelText: label, prefixIcon: Icon(icon), hintText: hint,
      filled: true, fillColor: Colors.white, border: border, enabledBorder: border);
  }
}

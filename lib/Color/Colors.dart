import 'package:flutter/material.dart';

class CountryGradients {
  static final Map<String, LinearGradient> gradients = {
    "India": const LinearGradient(
      colors: [Color(0xFFFF9933), Colors.white, Color(0xFF138808)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    "Wallis and Futuna": const LinearGradient(
      colors: [Color(0xFF003366), Color(0xFFFF0000)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    "Bolivia": const LinearGradient(
      colors: [Color(0xFFCE1126), Color(0xFFF9DD16)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    "Marshall Islands": const LinearGradient(
      colors: [Color(0xFF003087), Color(0xFFDC143C)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    "British Indian Ocean Territory": const LinearGradient(
      colors: [Color(0xFF0052B4), Color(0xFFF0F0F0)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  };
}
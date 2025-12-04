import 'package:flutter/material.dart';

class AppColors {
  static const blackColor = Color(0xFF000000);
  static const whiteColor = Color(0xFFFFFFFF);
  static const primaryColor = Color(0xFFD4AF37);
  static const greenColor = Color(0xFF159470);
  static const redColor = Color(0xFFA43737);
  static const strokeColor = Color(0xFF3F3F3F);
  static const strokeColor2 = Color(0xFFD9DBE9);
  static const tertiaryColor = Color(0xFFBFBFBF);
  static const tertiaryColor2 = Color(0xFFA2A2A2);

 //Linear Gradients
  static const goldR1Color1 = Color(0xFFAC9252); // rgba(172, 146, 82, 1)
  static const goldR1Color2 = Color(0xFFFDF5A6); // rgba(253, 245, 166, 1)
  static const goldR1Color3 = Color(0xFFBEA35D); // rgba(190, 163, 93, 1)
  static const goldR1Color4 = Color(0xFFF0DC91); // rgba(240, 220, 145, 1)
  static const goldR1Color5 = Color(0xFFFDF5A8); // rgba(253, 245, 168, 1)
  static const goldR1Color6 = Color(0xFFB89B57); // rgba(184, 155, 87, 1)

  static LinearGradient get primaryGradient => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(0xFFAC9252), 
          Color(0xFFFDF5A6), 
          Color(0xFFBEA35D), 
          Color(0xFFF0DC91), 
          Color(0xFFFDF5A8), 
          Color(0xFFB89B57),
        ],
        stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
      );
}
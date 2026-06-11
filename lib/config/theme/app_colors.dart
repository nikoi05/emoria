import 'package:flutter/material.dart';

class AppColors {
 static const Color splashBackground = Color(0xFFE9C6DD);
 static const Color splashText = Color(0xFFD78989);

 static const LinearGradient landingGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFE9C6DD),
    Color(0xFFF3D4D4),
    Color(0xFFD78989), // Fixed the closing parenthesis typo here
  ], // Added the missing list bracket here
);

}
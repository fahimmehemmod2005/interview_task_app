import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const Color blue = Color(0xff0A8ED9);
  static const Color grey300 = Color(0xff838383);
  static const Color grey500 = Color(0xff858585);
  static const Color white = Color(0xFFFFFFFF);
  static const Color white100 = Color(0xffD7D7D7);
  static const Color black = Color(0xff000000);
  static const Color fillColor = Color(0xffF7F7F7);
  static const Gradient blueLinear = LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: [Color(0xffA0DAFB), Color(0xff0A8ED9)],
  );
}

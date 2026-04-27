import 'package:flutter/animation.dart';

class AppDurations {
  AppDurations._();
  static const Duration micro = Duration(milliseconds: 200);
  static const Duration fast = Duration(milliseconds: 300);
  static const Duration normal = Duration(milliseconds: 400);
  static const Duration slow = Duration(milliseconds: 600);
  static const Duration spring = Duration(milliseconds: 500);
  static const Duration bounce = Duration(milliseconds: 700);
  static const Duration pop = Duration(milliseconds: 500);
  static const Duration wiggle = Duration(milliseconds: 400);
  static const Duration celebrate = Duration(milliseconds: 1000);
}

class AppCurves {
  AppCurves._();
  static const Curve micro = Curves.easeOut;
  static const Curve fast = Curves.easeOutCubic;
  static const Curve normal = Curves.easeOutCubic;
  static const Curve slow = Curves.easeOutExpo;
  static const Curve spring = Curves.easeOutBack;
  static const Curve bounce = Curves.elasticOut;
  static const Curve pop = Curves.elasticOut;
  static const Curve wiggle = Curves.easeInOut;
}

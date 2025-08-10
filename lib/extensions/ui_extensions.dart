import 'package:flutter/material.dart';

extension MediaQueryValues on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get shortestSide => MediaQuery.of(this).size.shortestSide;
  double scaledFont(double baseSize) => baseSize * (shortestSide / 400);
  double scaledHeight(double baseHeight, {double baseScreenHeight = 800}) =>
      baseHeight * (screenHeight / baseScreenHeight);

  // Width scaling from base design width
  double scaledWidth(double baseWidth, {double baseScreenWidth = 360}) =>
      baseWidth * (screenWidth / baseScreenWidth);
}

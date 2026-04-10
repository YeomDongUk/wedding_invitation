import 'package:flutter/material.dart';

const double _designWidth = 1125;

extension AppScaleContext on BuildContext {
  double get width {
    return MediaQuery.sizeOf(this).width.clamp(0.0, _designWidth);
  }

  double get scale {
    return width / _designWidth;
  }
}

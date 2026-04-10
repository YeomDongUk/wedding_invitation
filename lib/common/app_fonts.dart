import 'package:flutter/material.dart';

abstract class AppFonts {
  static const nanum = _NanumFont();
  static const buJangNim = _SingleFont('NanumGangBuJangNimCe');
  static const gangInHan = _SingleFont('NanumGangInHanWiRo');
  static const zen = _SingleFont('ZenSerif');
}

class _NanumFont {
  const _NanumFont();

  TextStyle regular({
    double fontSize = 16,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      TextStyle(
        fontFamily: 'NanumMyeongjo',
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  TextStyle bold({
    double fontSize = 16,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      TextStyle(
        fontFamily: 'NanumMyeongjo',
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  TextStyle extra({
    double fontSize = 16,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      TextStyle(
        fontFamily: 'NanumMyeongjo',
        fontSize: fontSize,
        fontWeight: FontWeight.w800,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
}

class _SingleFont {
  final String family;
  const _SingleFont(this.family);

  TextStyle regular({
    double fontSize = 16,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      TextStyle(
        fontFamily: family,
        fontSize: fontSize,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
}

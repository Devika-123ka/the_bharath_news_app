import 'package:flutter/material.dart';

class TextStyles {
  static getHeadLine1(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? textColor,
      double? height}) {
    return getBaseStyle(fontSize ?? 32, fontWeight ?? FontWeight.w400,
        textColor ?? Colors.black, height);
  }

  static heading12(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      double? height}) {
    return getBaseStyle(fontSize ?? 12, fontWeight ?? FontWeight.w400,
        color ?? Colors.black, height);
  }

  static heading14(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      double? height}) {
    return getBaseStyle(fontSize ?? 14, fontWeight ?? FontWeight.w400,
        color ?? Colors.black, height);
  }

  static heading16(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      double? height}) {
    return getBaseStyle(fontSize ?? 16, fontWeight ?? FontWeight.w500,
        color ?? Colors.black, height);
  }

  static heading18(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      double? height}) {
    return getBaseStyle(fontSize ?? 18, fontWeight ?? FontWeight.w700,
        color ?? Colors.black, height);
  }

  static heading20(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      double? height}) {
    return getBaseStyle(fontSize ?? 20, fontWeight ?? FontWeight.w600,
        color ?? Colors.black, height);
  }

  static TextStyle getBaseStyle(
      double fontSize, FontWeight fontWeight, Color color, double? height,
      {TextDecoration? decoration, Color? decorationColor}) {
    return TextStyle(
      fontFamily: interfamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }
}

const interfamily = "Inter";

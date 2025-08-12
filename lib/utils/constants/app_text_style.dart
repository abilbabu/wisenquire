import 'package:flutter/material.dart';

// ignore: camel_case_types
class apptextstyle {
  static TextStyle Boldstyle({required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Regular",
      fontWeight: FontWeight.bold,
      color: color,
    );
  }

  static TextStyle Regularstyle({required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Light",
      fontWeight: FontWeight.w800,
      color: color,
    );
  }

  static TextStyle SemiBoldstyle({required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Light",
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle lightstyle({required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Light",
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle Mediumstyle({required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Light",
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle ExtraLightItalicstyle(
      {required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Light",
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle Italicstyle({required double fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: "Poppins-Light",
      fontWeight: FontWeight.w600,
      color: color,
    );
  }
}

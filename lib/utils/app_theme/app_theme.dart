import 'dart:math';
import 'package:flutter/material.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';

class AppTheme {
  // light color
  static ThemeData lighttheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: ColorConstants.whitecolor,
    // Drawer Theme
    drawerTheme: const DrawerThemeData(
      backgroundColor: ColorConstants.whitecolor,
    ),
    // Text Selected Theme
    textSelectionTheme: const TextSelectionThemeData(
        selectionColor: ColorConstants.lightBlack,
        cursorColor: ColorConstants.blackcolor,
        selectionHandleColor: ColorConstants.lightBlack),
    // Text Button Theme
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(ColorConstants.blackcolor),
        backgroundColor: WidgetStateProperty.all(ColorConstants.whitecolor),
        foregroundColor: WidgetStateProperty.all(ColorConstants.blackcolor),
        surfaceTintColor: WidgetStateProperty.all(ColorConstants.blackcolor),
        textStyle: WidgetStateProperty.all(
          apptextstyle.Regularstyle(
            fontSize: 15,
            color: ColorConstants.blackcolor,
          ),
        ),
      ),
    ),
    //Text InputDecoration Theme
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: ColorConstants.blackcolor),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: ColorConstants.lightBlack),
        borderRadius: BorderRadius.circular(10),
      ),
      labelStyle: apptextstyle.Boldstyle(
          fontSize: 14, color: ColorConstants.blackcolor),
      suffixIconColor: ColorConstants.blackcolor,
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: ColorConstants.errormsgcolor),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
            color: ColorConstants.errormsgcolor, width: sqrt1_2),
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    // Icon Theme
    iconTheme: const IconThemeData(color: ColorConstants.blackcolor, weight: 2),
    listTileTheme: const ListTileThemeData(
      textColor: ColorConstants.blackcolor,
      iconColor: ColorConstants.blackcolor,
    ),
    // App Bar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: ColorConstants.whitecolor,
      surfaceTintColor: ColorConstants.whitecolor,
      titleTextStyle: apptextstyle.Boldstyle(
          fontSize: 25, color: ColorConstants.blackcolor),
      actionsIconTheme: const IconThemeData(
        color: ColorConstants.blackcolor,
      ),
    ),
    // ElevatedButton Theme
    elevatedButtonTheme: const ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(ColorConstants.buttoncolor),
      ),
    ),
    // Text Theme
    textTheme: const TextTheme(
      bodySmall: TextStyle(color: ColorConstants.blackcolor),
      displayLarge: TextStyle(color: ColorConstants.blackcolor),
      labelSmall: TextStyle(color: ColorConstants.blackcolor),
      displaySmall: TextStyle(color: ColorConstants.blackcolor),
      displayMedium: TextStyle(color: ColorConstants.blackcolor),
      headlineLarge: TextStyle(color: ColorConstants.blackcolor),
      headlineMedium: TextStyle(color: ColorConstants.blackcolor),
      headlineSmall: TextStyle(color: ColorConstants.blackcolor),
      labelMedium: TextStyle(color: ColorConstants.blackcolor),
      titleSmall: TextStyle(color: ColorConstants.blackcolor),
      bodyLarge: TextStyle(color: ColorConstants.blackcolor),
      bodyMedium: TextStyle(color: ColorConstants.blackcolor),
      titleLarge: TextStyle(color: ColorConstants.blackcolor),
      titleMedium: TextStyle(color: ColorConstants.blackcolor),
      labelLarge: TextStyle(color: ColorConstants.blackcolor),
    ),
    // Bottomnavigationbar theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: ColorConstants.buttoncolor,
      unselectedItemColor: ColorConstants.lightBlack,
    ),
    // snak bar theme
    snackBarTheme: const SnackBarThemeData(
        actionTextColor: ColorConstants.whitecolor,
        backgroundColor: ColorConstants.snakbarcolor,
        contentTextStyle: TextStyle(color: ColorConstants.whitecolor),
        elevation: 20),
    // radio button color
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(ColorConstants.blackcolor),
      overlayColor: WidgetStateProperty.all(ColorConstants.blackcolor),
    ),
    // switch button color
    switchTheme: SwitchThemeData(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return ColorConstants.whitecolor; // ON
        }
        return ColorConstants.lightcolor; // OFF
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return ColorConstants.blackcolor; // ON
        }
        return ColorConstants.lightBlack; // OFF
      }),
    ),
  );

// >>> Dark Theme Sections ---------------------------------------------------------!
  static ThemeData darktheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ColorConstants.blackcolor,
    // text Selection Theme
    textSelectionTheme: const TextSelectionThemeData(
        selectionColor: ColorConstants.lightBlack,
        cursorColor: ColorConstants.blackcolor,
        selectionHandleColor: ColorConstants.lightBlack),
    // Drawer Theme
    drawerTheme: const DrawerThemeData(
      backgroundColor: ColorConstants.drawercolor,
    ),
    // Text Button Theme
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(ColorConstants.whitecolor),
        backgroundColor: WidgetStateProperty.all(ColorConstants.blackcolor),
        foregroundColor: WidgetStateProperty.all(ColorConstants.whitecolor),
        surfaceTintColor: WidgetStateProperty.all(ColorConstants.whitecolor),
        textStyle: WidgetStateProperty.all(
          apptextstyle.Regularstyle(
            fontSize: 15,
            color: ColorConstants.whitecolor,
          ),
        ),
      ),
    ),
    //Text InputDecoration Theme
    inputDecorationTheme: InputDecorationTheme(
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: ColorConstants.whitecolor),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: ColorConstants.whitecolor),
          borderRadius: BorderRadius.circular(10),
        ),
        labelStyle: apptextstyle.Boldstyle(
            fontSize: 14, color: ColorConstants.whitecolor),
        suffixIconColor: ColorConstants.whitecolor,
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: ColorConstants.errormsgcolor),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              color: ColorConstants.errormsgcolor, width: sqrt1_2),
          borderRadius: BorderRadius.circular(12),
        )),
    // icon theme
    iconTheme: const IconThemeData(color: ColorConstants.whitecolor, weight: 2),
    listTileTheme: const ListTileThemeData(
      textColor: ColorConstants.whitecolor,
      iconColor: ColorConstants.whitecolor,
    ),
    // AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: ColorConstants.blackcolor,
      surfaceTintColor: ColorConstants.blackcolor,
      titleTextStyle: apptextstyle.Boldstyle(
          fontSize: 25, color: ColorConstants.whitecolor),
      actionsIconTheme: const IconThemeData(
        color: ColorConstants.whitecolor,
      ),
      foregroundColor: ColorConstants.whitecolor,
    ),
    // ElevatedButton Theme
    elevatedButtonTheme: const ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(ColorConstants.primarycolor),
      ),
    ),
    // Text theme
    textTheme: const TextTheme(
      bodySmall: TextStyle(color: ColorConstants.whitecolor),
      displayLarge: TextStyle(color: ColorConstants.whitecolor),
      labelSmall: TextStyle(color: ColorConstants.whitecolor),
      displaySmall: TextStyle(color: ColorConstants.whitecolor),
      displayMedium: TextStyle(color: ColorConstants.whitecolor),
      headlineLarge: TextStyle(color: ColorConstants.whitecolor),
      headlineMedium: TextStyle(color: ColorConstants.whitecolor),
      headlineSmall: TextStyle(color: ColorConstants.whitecolor),
      labelMedium: TextStyle(color: ColorConstants.whitecolor),
      titleSmall: TextStyle(color: ColorConstants.whitecolor),
      bodyLarge: TextStyle(color: ColorConstants.whitecolor),
      bodyMedium: TextStyle(color: ColorConstants.whitecolor),
      titleLarge: TextStyle(color: ColorConstants.whitecolor),
      titleMedium: TextStyle(color: ColorConstants.whitecolor),
      labelLarge: TextStyle(color: ColorConstants.whitecolor),
    ),
    // Bottomnavigationbar theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: ColorConstants.buttoncolor,
      unselectedItemColor: ColorConstants.lightBlack,
    ),
    // snak bar theme
    snackBarTheme: const SnackBarThemeData(
        actionTextColor: ColorConstants.whitecolor,
        backgroundColor: ColorConstants.snakbarcolor,
        contentTextStyle: TextStyle(color: ColorConstants.whitecolor),
        elevation: 20),
    // radio button color
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(ColorConstants.whitecolor),
      overlayColor: WidgetStateProperty.all(ColorConstants.whitecolor),
    ),
    // switch button color
    switchTheme: SwitchThemeData(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return ColorConstants.blackcolor; // ON
        }
        return ColorConstants.lightcolor; // OFF
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return ColorConstants.whitecolor; // ON
        }
        return ColorConstants.lightBlack; // OFF
      }),
    ),
    // text button
  );
}

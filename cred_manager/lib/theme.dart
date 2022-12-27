import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class Themes {
  static ThemeData getLightTheme() {
    const disabledColor = Color(0xffD9D9D9);
    const primaryColor = Color(0xff405ba4);
    const errorColor = Color(0xffAE0001);
    const lightTextColor = Color(0xffb9b9b9);
    const primaryTextColor = Colors.white;
    const backgroundColor = Colors.black;
    const foreGroundColor = Colors.white;

    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: Colors.white,
      backgroundColor: Colors.white,
      canvasColor: Colors.white,
      errorColor: errorColor,
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        brightness: Brightness.light,
        disabledColor: disabledColor,
        labelStyle: const TextStyle(color: primaryColor),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        secondarySelectedColor: primaryColor,
        selectedColor: primaryColor,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: primaryColor, width: 1),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      iconTheme: const IconThemeData(color: primaryColor),

      /// App
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        color: primaryColor,
        elevation: 3.0,
        iconTheme: IconThemeData(color: Colors.white, size: 30),
      ),
      textTheme: TextTheme(
        headline1: GoogleFonts.roboto(
            fontSize: 40, fontWeight: FontWeight.w400, color: Colors.black),
        headline2: GoogleFonts.roboto(
            fontSize: 35, fontWeight: FontWeight.w400, color: Colors.black),
        headline3: GoogleFonts.roboto(
            fontSize: 22, fontWeight: FontWeight.w500, color: Colors.black),
        headline4: GoogleFonts.roboto(
            fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black),
        headline5: GoogleFonts.roboto(
            fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
        headline6: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
        subtitle1: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black),
        subtitle2: GoogleFonts.roboto(
            fontSize: 12, fontWeight: FontWeight.w500, color: lightTextColor),
        bodyText1: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w400, color: lightTextColor),
        bodyText2: GoogleFonts.roboto(
            fontSize: 12, fontWeight: FontWeight.w400, color: lightTextColor),
        button: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500),
        caption: GoogleFonts.roboto(fontSize: 12, fontWeight: FontWeight.w400),
        overline: GoogleFonts.roboto(
            fontSize: 10, fontWeight: FontWeight.w400, letterSpacing: 0.5),
      ),
      buttonTheme: ButtonThemeData(
        disabledColor: disabledColor,
        buttonColor: primaryColor,
        height: 44,
        minWidth: 44,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        textTheme:
            ButtonTextTheme.primary, //  <-- this auto selects the right color
      ),
      cardTheme: CardTheme(
          margin: const EdgeInsets.all(16.0),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          shadowColor: primaryColor),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: primaryTextColor,
        elevation: 1,
        iconSize: 35,
      ),
    );
  }

  static ThemeData getDarkTheme() {
    const disabledColor = Color(0xffD9D9D9);
    const primaryColor = Color.fromARGB(255, 41, 151, 204);
    const errorColor = Color(0xffAE0001);
    const shadowColor = Colors.grey;
    const lightTextColor = Color(0xffb9b9b9);
    const primaryTextColor = Colors.white;
    const backgroundColor2 = Color.fromARGB(255, 15, 42, 80);
    const backgroundColor = Color.fromARGB(255, 3, 22, 35);
    const foreGroundColor = Colors.white;

    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      backgroundColor: backgroundColor,
      canvasColor: backgroundColor2,
      errorColor: errorColor,
      focusColor: foreGroundColor,
      brightness: Brightness.dark,
      chipTheme: ChipThemeData(
        backgroundColor: backgroundColor,
        disabledColor: disabledColor,
        labelStyle: const TextStyle(color: primaryColor),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        secondaryLabelStyle: const TextStyle(color: foreGroundColor),
        secondarySelectedColor: primaryColor,
        selectedColor: primaryColor,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: backgroundColor, width: 1),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      iconTheme: const IconThemeData(color: primaryColor, size: 20),

      /// App
      appBarTheme: const AppBarTheme(
          color: backgroundColor,
          elevation: 0.0,
          iconTheme: IconThemeData(color: primaryColor, size: 25),
          foregroundColor: foreGroundColor),
      textTheme: TextTheme(
        headline1: GoogleFonts.roboto(
            fontSize: 27, fontWeight: FontWeight.w400, color: primaryTextColor),
        headline2: GoogleFonts.roboto(
            fontSize: 25, fontWeight: FontWeight.w400, color: primaryTextColor),
        headline3: GoogleFonts.roboto(
            fontSize: 22, fontWeight: FontWeight.w500, color: primaryTextColor),
        headline4: GoogleFonts.roboto(
            fontSize: 18, fontWeight: FontWeight.w500, color: primaryTextColor),
        headline5: GoogleFonts.roboto(
            fontSize: 16, fontWeight: FontWeight.w500, color: primaryTextColor),
        headline6: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w500, color: primaryTextColor),
        subtitle1: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w400, color: primaryTextColor),
        subtitle2: GoogleFonts.roboto(
            fontSize: 12, fontWeight: FontWeight.w500, color: primaryTextColor),
        bodyText1: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w400, color: primaryTextColor),
        bodyText2: GoogleFonts.roboto(
            fontSize: 12, fontWeight: FontWeight.w400, color: primaryTextColor),
        button: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500),
        caption: GoogleFonts.roboto(fontSize: 10, fontWeight: FontWeight.w400),
        overline: GoogleFonts.roboto(
            fontSize: 10, fontWeight: FontWeight.w400, letterSpacing: 0.5),
      ),
      buttonTheme: ButtonThemeData(
        disabledColor: disabledColor,
        buttonColor: primaryColor,
        height: 44,
        minWidth: 44,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        textTheme:
            ButtonTextTheme.primary, //  <-- this auto selects the right color
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(primary: primaryTextColor),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              primary: primaryColor,
              textStyle: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: primaryTextColor))),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              primary: primaryColor,
              side: const BorderSide(width: 1, color: primaryColor),
              textStyle: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: primaryTextColor))),
      cardTheme: CardTheme(
        color: backgroundColor,
        margin: const EdgeInsets.all(16.0),
        elevation: 0,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: const BorderSide(
              color: lightTextColor,
              width: 0.5,
            )),
        shadowColor: shadowColor,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: primaryTextColor,
        elevation: 1,
        iconSize: 35,
      ),
    );
  }
}

extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String hexString) {
    try {
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (ex) {
      return Colors.white;
    }
  }

  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  String toHex({bool leadingHashSign = true}) => '${leadingHashSign ? '#' : ''}'
      '${alpha.toRadixString(16).padLeft(2, '0')}'
      '${red.toRadixString(16).padLeft(2, '0')}'
      '${green.toRadixString(16).padLeft(2, '0')}'
      '${blue.toRadixString(16).padLeft(2, '0')}';
}

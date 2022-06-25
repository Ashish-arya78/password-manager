import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Themes {
  static ThemeData getTheme() {
    const disabledColor = Color(0xffD9D9D9);
    const accentColor = Color(0xff222F5B);
    const errorColor = Color(0xffAE0001);
    const successColor = Color(0xff2A623D);

    return ThemeData(
      primaryColor: accentColor,
      scaffoldBackgroundColor: Colors.white,
      backgroundColor: Colors.white,
      accentColor: accentColor,
      canvasColor: Colors.white,
      errorColor: errorColor,
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        brightness: Brightness.light,
        disabledColor: disabledColor,
        labelStyle: TextStyle(color: accentColor),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        secondaryLabelStyle: TextStyle(color: Colors.white),
        secondarySelectedColor: accentColor,
        selectedColor: accentColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: accentColor, width: 1),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      iconTheme: IconThemeData(color: accentColor),

      /// App
      appBarTheme: AppBarTheme(
          brightness: Brightness.light,
          color: accentColor,
          elevation: 3.0,
          iconTheme: IconThemeData(color: Colors.white, size: 30),
          textTheme: TextTheme(
            headline6: GoogleFonts.roboto(
                fontSize: 25,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.15,
                color: Colors.white),
          )),
      textTheme: TextTheme(
        headline1: GoogleFonts.roboto(
            fontSize: 40, fontWeight: FontWeight.w400, color: successColor),
        headline2: GoogleFonts.roboto(
            fontSize: 35, fontWeight: FontWeight.w400, color: successColor),
        headline3: GoogleFonts.roboto(
            fontSize: 22, fontWeight: FontWeight.w500, color: successColor),
        headline4: GoogleFonts.roboto(
            fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black),
        headline5: GoogleFonts.roboto(
            fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
        headline6: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
        subtitle1: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black),
        subtitle2: GoogleFonts.roboto(
            fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black),
        bodyText1: GoogleFonts.roboto(
            fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black),
        bodyText2: GoogleFonts.roboto(
            fontSize: 12, fontWeight: FontWeight.w400, color: Colors.black),
        button: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500),
        caption: GoogleFonts.roboto(fontSize: 12, fontWeight: FontWeight.w400),
        overline: GoogleFonts.roboto(
            fontSize: 10, fontWeight: FontWeight.w400, letterSpacing: 0.5),
      ),
      buttonTheme: ButtonThemeData(
        disabledColor: disabledColor,
        buttonColor: accentColor,
        height: 44,
        minWidth: 44,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        textTheme:
            ButtonTextTheme.primary, //  <-- this auto selects the right color
      ),
      cardTheme: CardTheme(
          margin: EdgeInsets.all(16.0),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          shadowColor: accentColor),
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

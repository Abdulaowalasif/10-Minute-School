import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppText {
  AppText._();

  static Text headline(String text, [Color? color]) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: color ?? Colors.black,
    ),
  );

  static Text cardTitle(String text, [Color? color]) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: color ?? Colors.black,
    ),
  );

  static Text body(String text) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
  );

  static Text hintText(String text) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Colors.grey,
    ),
  );

  static Text customText(
    String text,
    double fontSize,
    Color fontColor,
    FontWeight fontWeight,
  ) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: fontColor,
    ),
  );
}

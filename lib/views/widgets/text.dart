import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget customText({
  required String text,
  double fontSize = 16,
  FontWeight fontWeight = FontWeight.normal,
  textAlign = TextAlign.left,
  Color color = const Color(0xFF1A1A1A),
}) {
  return Text(
    text,
    textAlign: textAlign,
    style: GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    ),
  );
}
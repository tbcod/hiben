import 'package:flutter/material.dart';

class TextView extends StatelessWidget {
  final String text;
  final double? letterHeight;
  final double fontSize;
  final Color color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final TextStyle? textStyle;
  final FontStyle fontStyle;
  final double? letterSpacing;
  final int? maxLines;

  const TextView(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.fontSize = 14,
    this.letterHeight,
    this.color = Colors.black87,
    this.fontWeight = FontWeight.w400,
    this.overflow = TextOverflow.ellipsis,
    this.textStyle,
    this.fontStyle = FontStyle.normal,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style:
          textStyle ??
          TextStyle(
            color: color,
            fontSize: fontSize,
            fontFamily: "Poppins",
            fontWeight: fontWeight,
            fontStyle: fontStyle,
            letterSpacing: letterSpacing,
            height: letterHeight,
          ),
    );
  }
}

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class StyleFonts {
  static TextStyle fontStyleApplied({required TextStyle styleOrigin, double? fontSize}) {
    return GoogleFonts.openSans(textStyle: styleOrigin, fontSize: fontSize);
  }
}

class StyleColors {
  static Color mainColorBlue = HexColor("00A0AE"); // blue
  static Color mainColorBlueShade = HexColor("f4f6ff"); // blue light
  static Color red = HexColor("c9082a"); // red
  static Color secondaryColor = HexColor("F4F6FF");
  static Color mainDarkerColor = HexColor("1C345E");
  static Color backgroundLayerColor = HexColor("F4F6FF");
  static Color offBlack = HexColor("1A1B1D");
  static Color softGrey = HexColor("EBEBEB");
  static Color sunsetOrange = HexColor("EF6E58");

  static Color warningYellow = HexColor("FFB932");

  static Color getPrimaryColor({required BuildContext context}) {
    return Theme.of(context).primaryColor;
  }
}

class StyleButton {
  static ButtonStyle standardElevated({
    Color? backgroundColor,
    Color? foregroundColor,
    double? elevation,
    EdgeInsetsGeometry? padding,
    BorderRadiusGeometry? borderRadius,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? StyleColors.mainColorBlue,
      foregroundColor: foregroundColor ?? Colors.white,
      elevation: elevation ?? 2.0,
      padding: padding ?? const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: borderRadius ?? BorderRadius.circular(8)),
    );
  }

  static ButtonStyle standardRounded({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? overlayColor,
    BorderSide? borderSide,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(foregroundColor ?? Colors.white),
      backgroundColor: WidgetStateProperty.all<Color>(backgroundColor ?? StyleColors.mainColorBlue),
      overlayColor: WidgetStateColor.resolveWith((states) => overlayColor ?? Colors.white12),
      side: WidgetStateProperty.all<BorderSide>(borderSide ?? BorderSide.none),
      elevation: WidgetStateProperty.all<double>(2),
      padding: WidgetStateProperty.all<EdgeInsetsGeometry>(contentPadding ?? const EdgeInsets.symmetric(horizontal: 40, vertical: 12)),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0))),
    );
  }

  static ButtonStyle standardOutlinedRounded({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? overlayColor,
    BorderSide? borderSide,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(foregroundColor ?? StyleColors.mainColorBlue),
      backgroundColor: WidgetStateProperty.all<Color>(backgroundColor ?? Colors.white),
      overlayColor: WidgetStateColor.resolveWith((states) => overlayColor ?? StyleColors.mainColorBlue.withAlpha(10)),
      side: WidgetStateProperty.all<BorderSide>(borderSide ?? BorderSide(width: 1, color: StyleColors.mainColorBlue)),
      elevation: WidgetStateProperty.all<double>(2),
      padding: WidgetStateProperty.all<EdgeInsetsGeometry>(contentPadding ?? const EdgeInsets.symmetric(horizontal: 40, vertical: 12)),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0))),
    );
  }

  static ButtonStyle standardDisable({Color? backgroundColor, EdgeInsetsGeometry? contentPadding}) {
    return ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
      backgroundColor: WidgetStateProperty.all<Color>(backgroundColor ?? Colors.grey),
      overlayColor: WidgetStateColor.resolveWith((states) => Colors.white12),
      elevation: WidgetStateProperty.all<double>(2),
      padding: WidgetStateProperty.all<EdgeInsetsGeometry>(contentPadding ?? const EdgeInsets.symmetric(horizontal: 40, vertical: 12)),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0))),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pokemon_sprout/helpers/styles.dart';

AppBar appbarStandard({required String title, Color? colorBG = Colors.transparent, Color? colorFG, VoidCallback? onBack}) {
  return AppBar(
    forceMaterialTransparency: true,
    backgroundColor: colorBG,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    foregroundColor: colorFG ?? StyleColors.offBlack,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: (colorFG ?? StyleColors.offBlack).computeLuminance() > 0.5 ? Brightness.dark : Brightness.light,
    ),
    title: Text(title, style: TextStyle(color: colorFG ?? StyleColors.offBlack)),
    leading: onBack != null ? IconButton(icon: Icon(Icons.arrow_back), onPressed: onBack) : null,
  );
}

import 'package:flutter/material.dart';
import 'package:pokemon_sprout/helpers/styles.dart';

class SproutButtonRoundedPrimary extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final bool? shrinkWidth;
  final Color? backgroundColor;
  final EdgeInsets? contentPadding;
  final void Function()? onPressed;
  const SproutButtonRoundedPrimary({
    super.key,
    required this.text,
    this.textStyle,
    this.shrinkWidth,
    this.backgroundColor,
    this.contentPadding,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (shrinkWidth ?? false) || (contentPadding != null) ? null : double.infinity,
      child: TextButton(
        onPressed: onPressed,
        style: StyleButton.standardRounded(backgroundColor: backgroundColor, contentPadding: contentPadding),
        child: Text(text, style: textStyle),
      ),
    );
  }
}

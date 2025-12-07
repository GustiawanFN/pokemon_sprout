import 'dart:math';

import 'package:flutter/material.dart';

class ContainerFullWidth extends StatelessWidget {
  final Widget child;
  const ContainerFullWidth({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: double.infinity, child: child);
  }
}

class ContainerByScreenWidthPercentage extends StatelessWidget {
  final double? widthPercentage;
  final double? heightPercentage;
  final double? maxWidth;
  final double? forceHeight;
  final Widget child;
  final double? horizontalMargin;
  const ContainerByScreenWidthPercentage({
    super.key,
    this.widthPercentage,
    this.heightPercentage,
    this.maxWidth,
    this.forceHeight,
    required this.child,
    this.horizontalMargin,
  });

  @override
  Widget build(BuildContext context) {
    var targetWidth = widthPercentage != null ? (MediaQuery.of(context).size.width - (horizontalMargin ?? 0.0)) * widthPercentage! : maxWidth;
    if (targetWidth != null && maxWidth != null) {
      targetWidth = max(targetWidth, maxWidth!);
    }
    return SizedBox(
      width: targetWidth,
      height: forceHeight ?? (heightPercentage != null ? MediaQuery.of(context).size.width * heightPercentage! : null),
      child: child,
    );
  }
}

class ContainerByScreenHeightPercentage extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget child;
  const ContainerByScreenHeightPercentage({super.key, this.width, this.height, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width != null ? MediaQuery.of(context).size.height * width! : null,
      height: height != null ? MediaQuery.of(context).size.height * height! : null,
      child: child,
    );
  }
}

class SizeReader extends StatefulWidget {
  final bool? disableRead;
  final void Function(double) onReadHeight;
  final Widget child;
  const SizeReader({super.key, this.disableRead, required this.onReadHeight, required this.child});

  @override
  State<SizeReader> createState() => _SizeReaderState();
}

class _SizeReaderState extends State<SizeReader> {
  @override
  void initState() {
    super.initState();

    if (widget.disableRead == true) {
    } else {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        if (mounted) {
          final renderBox = context.findRenderObject() as RenderBox?;
          final size = renderBox?.size;
          widget.onReadHeight.call(size?.height ?? 0);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

import 'package:flutter/material.dart';
import 'package:pokemon_sprout/helpers/utils.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageAsset extends StatelessWidget {
  final String filename;
  final Color? color;
  final double? height;
  final double? width;
  final BoxFit? fit;
  const ImageAsset({super.key, required this.filename, this.color, this.height, this.width, this.fit});

  @override
  Widget build(BuildContext context) {
    var assetPath = UtilPath.pathResImages + filename;
    return Image.asset(assetPath, color: color, height: height, width: width, fit: fit ?? BoxFit.contain);
  }
}

class ImageSVG extends StatelessWidget {
  final String filename;
  final Color? color;
  final BoxFit? fit;
  final double? height;
  final double? width;
  const ImageSVG({super.key, required this.filename, this.color, this.fit, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    var assetPath = "${UtilPath.pathResSVG}$filename.svg";
    return SvgPicture.asset(
      assetPath,
      height: height,
      width: width,
      colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
      fit: fit ?? BoxFit.contain,
    );
  }
}

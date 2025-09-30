import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomLocalImageView extends StatelessWidget {
  final String assetName;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit? fit;
  const CustomLocalImageView({
    super.key,
    required this.assetName,
    this.height = 24,
    this.width = 24,
    this.color,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    final isSVG = assetName.contains('.svg');
    if (isSVG) {
      return SvgPicture.asset(
        assetName,
        height: height,
        width: width,
        fit: fit ?? BoxFit.contain,
        colorFilter: (color != null)
            ? ColorFilter.mode(color!, BlendMode.srcIn)
            : null,
      );
    } else {
      return Image.asset(
        assetName,
        height: height,
        width: width,
        fit: fit,
        color: color,
      );
    }
  }
}

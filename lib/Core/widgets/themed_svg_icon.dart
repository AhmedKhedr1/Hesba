import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ThemedSvgIcon extends StatelessWidget {
  const ThemedSvgIcon({
    super.key,
    required this.lightIcon,
    required this.darkIcon,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.color,
  });

  final String lightIcon;
  final String darkIcon;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return SvgPicture.asset(
      isLight ? lightIcon : darkIcon,
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
      width: width,
      height: height,
      fit: fit,
    );
  }
}

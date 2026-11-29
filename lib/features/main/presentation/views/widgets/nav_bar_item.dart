import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';

class NavBarItem extends StatelessWidget {
  const new({
    super.key,
    required this.imageLight,
    required this.imageDark,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String imageLight;
  final String imageDark;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        onTap: onTap,
        child: Column(
          children: [
            ThemedSvgIcon(
              lightIcon: imageLight,
              darkIcon: imageDark,
              color: selected ? context.colors.primary : null,
              fit: BoxFit.scaleDown,
              width: AppIconSize.small,
              height: AppIconSize.small,
            ),
            AppGap.vXs,
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.navLabel.copyWith(
                color: selected
                    ? context.colors.primary
                    : context.colors.textSecondary,
              ),
            ),
            AppGap.vXs,
            Container(
              width: AppNavSize.activeDot,
              height: AppNavSize.activeDot,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? context.colors.primary : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

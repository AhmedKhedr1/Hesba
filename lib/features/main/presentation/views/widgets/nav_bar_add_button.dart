import 'package:flutter/material.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/themes/app_colors.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/generated/l10n.dart';

class NavBarAddButton extends StatelessWidget {
  const new({
    super.key,
    required this.l10n,
    required this.colors,
    required this.onAddTap,
  });

  final S l10n;
  final AppColors colors;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Semantics(
        button: true,
        label: l10n.addTransaction,
        excludeSemantics: true,
        child: Material(
          color: colors.primary,
          shape: CircleBorder(side: BorderSide(width: 0)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onAddTap,
            child: SizedBox(
              width: AppNavSize.addButton,
              height: AppNavSize.addButton,
              child: ThemedSvgIcon(
                lightIcon: AppAssets.addLight,
                darkIcon: AppAssets.addDark,
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

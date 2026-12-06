import 'package:flutter/material.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';

class Edit_button extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: AppButtonSize.heightSmall,
        child: TextButton(
          onPressed: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ThemedSvgIcon(
                lightIcon: AppAssets.editLight,
                darkIcon: AppAssets.editDark,
                width: AppIconSize.small,
              ),
              AppGap.hSm,
              Text(context.l10n.edit),
            ],
          ),
        ),
      ),
    );
  }
}

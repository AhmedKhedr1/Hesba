// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/features/profile/data/models/settings_item_model.dart';

class SettingsItem extends StatelessWidget {
  new({
    super.key,
    required this._settingsItemModel,
    required this.borderRadius,
    required this.onTap,
  });
  final SettingsItemModel _settingsItemModel;
  final BorderRadius? borderRadius;
  Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: borderRadius,

          border: Border.all(
            color: context.colors.border,
            width: AppBorderWidth.thin,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: AppComponentSize.statIconCircle,
              height: AppComponentSize.statIconCircle,
              decoration: BoxDecoration(
                border: Border.all(
                  color:
                      _settingsItemModel.color?.withValues(alpha: 0.2) ??
                      context.colors.primary.withValues(alpha: 0.2),
                  width: AppBorderWidth.thin,
                ),
                color:
                    _settingsItemModel.color?.withValues(alpha: 0.15) ??
                    context.colors.primary.withValues(alpha: 0.15),

                shape: BoxShape.circle,
              ),
              child: ThemedSvgIcon(
                lightIcon: _settingsItemModel.imageLight,
                darkIcon: _settingsItemModel.imageDark,
                fit: BoxFit.scaleDown,
              ),
            ),
            AppGap.hMd,
            Text(
              _settingsItemModel.title,
              style: AppTextStyles.titleSmall.copyWith(
                color: _settingsItemModel.color,
              ),
            ),
            Spacer(),
            Icon(
              Icons.chevron_right_rounded,
              color: _settingsItemModel.color ?? context.colors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

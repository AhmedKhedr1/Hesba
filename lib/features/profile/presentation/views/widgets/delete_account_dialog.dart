import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

class DeleteAccountDialog extends StatelessWidget {
  const DeleteAccountDialog({super.key, required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AlertDialog(
      backgroundColor: colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppGap.vLg,
          Text(
            context.l10n.deleteAccount,
            style: AppTextStyles.title.copyWith(
              color: context.colors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          AppGap.vSm,
          Text(
            context.l10n.deleteAccountConfirmation,
            style: AppTextStyles.body.copyWith(
              color: context.colors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          AppGap.vLg,
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: context.colors.primary,
                    backgroundColor: context.colors.primary.withValues(
                      alpha: 0.1,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    textStyle: AppTextStyles.button,
                  ),
                  child: Text(context.l10n.cancel),
                ),
              ),
              AppGap.hSm,
              Expanded(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onConfirm();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: context.colors.logout,
                    backgroundColor: context.colors.logout.withValues(
                      alpha: 0.1,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    textStyle: AppTextStyles.button,
                  ),
                  child: Text(context.l10n.confirm),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

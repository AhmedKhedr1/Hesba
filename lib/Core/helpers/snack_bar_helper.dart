import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

enum AppSnackBarType { success, error }

class SnackBarHelper {
  SnackBarHelper._();

  static const Duration _duration = Duration(seconds: 3);

  static void show(
    BuildContext context, {
    required String title,
    required String message,
    required AppSnackBarType type,
  }) {
    final isSuccess = type == AppSnackBarType.success;

    final statusColor = isSuccess
        ? context.colors.successBorder
        : context.colors.errorBorder;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: _duration,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          showCloseIcon: false,
          dismissDirection: DismissDirection.horizontal,
          content: Container(
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.colors.border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 4.w,vertical: 4.h),
                  child: Row(
                    children: [
                      Icon(
                        isSuccess
                            ? Icons.check_circle_outline
                            : Icons.cancel_outlined,
                        color: statusColor,
                        size: 26,
                      ),
                      AppGap.hMd,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTextStyles.bodyLarge.copyWith(
                                color: context.colors.textPrimary,
                              ),
                            ),
                            AppGap.vXs,
                            Text(
                              message,
                              style: AppTextStyles.body.copyWith(
                                color: context.colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: _duration,
                  builder: (context, value, child) {
                    return ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(16),
                      ),
                      child: LinearProgressIndicator(
                        value: value,
                        minHeight: 3,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation(statusColor),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
  }
}

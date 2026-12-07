import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

class TransactionDetailsInfoItem extends StatelessWidget {
  const TransactionDetailsInfoItem({
    super.key,
    required this.title,
    required this.value,
    this.borderRadius,
  });

  final String title;
  final String value;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(
            title,
            style: AppTextStyles.bodyLarge.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          Spacer(),
          Text(value, style: AppTextStyles.bodyLarge),
        ],
      ),
    );
  }
}

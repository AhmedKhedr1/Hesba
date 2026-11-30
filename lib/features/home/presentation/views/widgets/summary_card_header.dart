

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

class SummaryCardHeader extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          context.l10n.remainingBalance,
          style: AppTextStyles.body.copyWith(color: Colors.white),
        ),
        Spacer(),
        Container(
          width: 76.w,
          height: 26.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: context.colors.primary.withValues(alpha: 0.1),
          ),
          child: Center(
            child: Text(
              context.l10n.updatedJustNow,
              style: AppTextStyles.caption.copyWith(
                color: context.colors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}


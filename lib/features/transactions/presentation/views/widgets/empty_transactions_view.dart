import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/routes/app_routes.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';

class EmptyTransactionsView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 24.h),
          width: 120.w,
          height: 120.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.primary.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: ThemedSvgIcon(
            lightIcon: AppAssets.invoicesLight,
            darkIcon: AppAssets.invoicesDark,
            color: context.colors.primary,
            width: 56,
            height: 56,
          ),
        ),
        AppGap.vXl,
        Text(context.l10n.noTransactionsThisMonth, style: AppTextStyles.title),
        AppGap.vSm,
        Text(
          context.l10n.addFirstTransactionHint,
          style: AppTextStyles.bodyMedium.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        AppGap.vXl,
        SizedBox(
          width: 140.w,
          height: 38.h,
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: context.colors.background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
                side: BorderSide(color: context.colors.primary),
              ),
            ),
            onPressed: () {
              GoRouter.of(context).push(AppRoutes.addTransactionView);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_outlined,
                  color: context.colors.primary,
                  size: 16.sp,
                ),
                AppGap.hXs,
                Text(
                  context.l10n.addTransaction,
                  style: AppTextStyles.titleSmall.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

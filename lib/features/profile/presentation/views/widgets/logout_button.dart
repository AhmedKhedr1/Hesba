import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/helpers/snack_bar_helper.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/Auth/presentation/providers/sign_out/sign_out_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/sign_out/sign_out_state.dart';

class LogoutButton extends ConsumerWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<SignOutState>(signOutProvider, (previous, next) {
      if (next is SignOutFailure) {
        SnackBarHelper.show(context, next.errMessage);
      }
    });

    final isLoading = ref.watch(signOutProvider) is SignOutLoading;
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 48.h,
        child: TextButton(
          onPressed: isLoading
              ? null
              : () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) =>
                        _buildLogoutDialog(dialogContext),
                  );

                  if (confirmed == true && context.mounted) {
                    ref.read(signOutProvider.notifier).signOut();
                  }
                },
          style: TextButton.styleFrom(
            backgroundColor: Colors.transparent,
            side: BorderSide(color: context.colors.logout, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout_outlined,
                color: context.colors.logout,
                size: 20.sp,
              ),
              AppGap.hSm,
              Text(
                context.l10n.logout,
                style: AppTextStyles.button.copyWith(
                  color: context.colors.logout,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  AlertDialog _buildLogoutDialog(BuildContext dialogContext) {
    return AlertDialog(
      backgroundColor: dialogContext.colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              color: dialogContext.colors.logout.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.logout_rounded,
              color: dialogContext.colors.logout,
              size: 30.sp,
            ),
          ),
          AppGap.vLg,
          Text(
            dialogContext.l10n.logoutConfirmTitle,
            style: AppTextStyles.title.copyWith(
              color: dialogContext.colors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          AppGap.vSm,
          Text(
            dialogContext.l10n.logoutConfirmMessage,
            style: AppTextStyles.body.copyWith(
              color: dialogContext.colors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          AppGap.vLg,
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  style: TextButton.styleFrom(
                    foregroundColor: dialogContext.colors.primary,
                    backgroundColor: dialogContext.colors.primary.withValues(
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
                  child: Text(dialogContext.l10n.cancel),
                ),
              ),
              AppGap.hSm,
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  style: TextButton.styleFrom(
                    foregroundColor: dialogContext.colors.logout,
                    backgroundColor: dialogContext.colors.logout.withValues(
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
                  child: Text(dialogContext.l10n.confirm),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

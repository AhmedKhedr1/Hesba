import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/main/presentation/views/widgets/nav_bar_add_button.dart';
import 'package:hesba/features/main/presentation/views/widgets/nav_bar_item.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onAddTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;

    return SizedBox(
      height: AppNavSize.barHeight,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: AppNavSize.barHeight,
            child: Material(
              color: colors.card,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: colors.border,
                  width: AppBorderWidth.thin,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Row(
                  children: [
                    Expanded(
                      child: NavBarItem(
                        imageLight: AppAssets.homeLight,
                        imageDark: AppAssets.homeDark,
                        label: l10n.home,
                        selected: currentIndex == 0,
                        onTap: () => onTap(0),
                      ),
                    ),
                    Expanded(
                      child: NavBarItem(
                        imageLight: AppAssets.transactionsLight,
                        imageDark: AppAssets.transactionsDark,
                        label: l10n.transactions,
                        selected: currentIndex == 1,
                        onTap: () => onTap(1),
                      ),
                    ),
                    SizedBox(width: AppNavSize.addButton + AppSpacing.lg),
                    Expanded(
                      child: NavBarItem(
                        imageLight: AppAssets.statisticsLight,
                        imageDark: AppAssets.statisticsDark,
                        label: l10n.statistics,
                        selected: currentIndex == 2,
                        onTap: () => onTap(2),
                      ),
                    ),
                    Expanded(
                      child: NavBarItem(
                        imageLight: AppAssets.accountLight,
                        imageDark: AppAssets.accountDark,
                        label: l10n.account,
                        selected: currentIndex == 3,
                        onTap: () => onTap(3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 26.h,
            child: NavBarAddButton(
              l10n: l10n,
              colors: colors,
              onAddTap: onAddTap,
            ),
          ),
        ],
      ),
    );
  }
}

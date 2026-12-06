import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';

class TransactionDetailsHeader extends StatelessWidget {
  const new({super.key, required this.transactionModel});

  final TransactionModel transactionModel;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppGap.vXl,
          Container(
            width: AppComponentSize.categoryTileWidth,
            height: AppComponentSize.categoryTileWidth,
            decoration: BoxDecoration(
              border: Border.all(
                color: context.colors.primary.withValues(alpha: 0.2),
                width: AppBorderWidth.thin,
              ),
              color: context.colors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: ThemedSvgIcon(
                lightIcon: transactionModel.category.imageLight,
                darkIcon: transactionModel.category.imageDark,
                width: 40.w,
                height: 40.h,
                color: context.colors.primary,
              ),
            ),
          ),
          AppGap.vLg,
          // category title
          Text('أكل وشرب', style: AppTextStyles.title),
          AppGap.vXl,
          Text(
            transactionModel.amount,
            style: AppTextStyles.headline.copyWith(
              color: transactionModel.type == TransactionType.income
                  ? context.colors.income
                  : context.colors.expense,
            ),
          ),
          AppGap.vXl,
        ],
      ),
    );
  }
}

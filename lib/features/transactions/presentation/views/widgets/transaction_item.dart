import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/routes/app_routes.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:intl/intl.dart';

class TransactionItem extends StatelessWidget {
  const new({super.key, required this._transactionModel});

  final TransactionModel _transactionModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context)
            .push(AppRoutes.transactionDetailsView, extra: _transactionModel);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 8.w),
        padding: AppPadding.categoryTile,
        width: double.infinity,
        height: 64.h,
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(
            color: context.colors.border,
            width: AppBorderWidth.thin,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: AppComponentSize.categoryIconCircle,
              height: AppComponentSize.categoryIconCircle,
              decoration: BoxDecoration(
                border: Border.all(
                  color: context.colors.primary.withValues(alpha: 0.2),
                  width: AppBorderWidth.thin,
                ),
                color: _transactionModel.type == TransactionType.income
                    ? context.colors.income.withValues(alpha: 0.1)
                    : context.colors.primary.withValues(alpha: 0.1),

                shape: BoxShape.circle,
              ),
              child: ThemedSvgIcon(
                lightIcon: _transactionModel.category.imageLight,
                darkIcon: _transactionModel.category.imageDark,
                fit: BoxFit.scaleDown,
                color: _transactionModel.type == TransactionType.income
                    ? context.colors.income
                    : context.colors.primary,
              ),
            ),
            AppGap.hSm,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _transactionModel.category.title,
                    style: AppTextStyles.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    _transactionModel.note ?? '',
                    style: AppTextStyles.body.copyWith(
                      color: context.colors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${_transactionModel.type == TransactionType.income ? '+' : '-'} ${_transactionModel.amount}',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: _transactionModel.type == TransactionType.income
                        ? context.colors.income
                        : context.colors.expense,
                  ),
                ),
                AppGap.vXs,
                Text(
                  DateFormat('HH:mm').format(_transactionModel.dateTime),
                  style: AppTextStyles.caption.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

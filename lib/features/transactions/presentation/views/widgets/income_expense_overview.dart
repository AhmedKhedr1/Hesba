import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/home/presentation/views/widgets/money_formatter.dart';

class IncomeExpenseSummary extends StatelessWidget {
  const IncomeExpenseSummary({
    super.key,
    required this.incomeMinor,
    required this.expenseMinor,
    required this.currency,
  });

  final int incomeMinor;
  final int expenseMinor;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SummaryItem(
            title: context.l10n.totalIncome,
            amount: MoneyFormatter.format(incomeMinor),
            currency: currency,
            color: context.colors.income,
          ),
        ),
        Container(width: 1.w, height: 18.h, color: context.colors.border),
        Expanded(
          child: _SummaryItem(
            title: context.l10n.totalExpenses,
            amount: MoneyFormatter.format(expenseMinor),
            currency: currency,
            color: context.colors.expense,
          ),
        ),
      ],
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.title,
    required this.amount,
    required this.currency,
    required this.color,
  });

  final String title;
  final String amount;
  final String currency;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8.w,
          height: 8.h,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        AppGap.hXs,
        Flexible(
          child: Text(
            title,
            style: AppTextStyles.caption.copyWith(
              color: context.colors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        AppGap.hXs,
        Flexible(
          child: Text(
            amount,
            style: AppTextStyles.body.copyWith(
              color: context.colors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        AppGap.hXs,
        Text(
          currency,
          style: AppTextStyles.caption.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}

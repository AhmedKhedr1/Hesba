import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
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

        Container(width: 1, height: 18, color: context.colors.border),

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
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          title,
          style: AppTextStyles.caption.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          amount,
          style: AppTextStyles.body.copyWith(color: context.colors.textPrimary),
        ),
        const SizedBox(width: 4),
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

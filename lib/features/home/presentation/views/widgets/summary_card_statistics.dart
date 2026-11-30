import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/home/presentation/views/widgets/income_expense_stat%20.dart';
import 'package:hesba/features/home/presentation/views/widgets/money_formatter.dart';

class SummaryCardStatistics extends StatelessWidget {
  const new({
    super.key,
    required this.incomeMinor,
    required this.currency,
    required this.expenseMinor,
  });

  final int incomeMinor;
  final String currency;
  final int expenseMinor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg + AppSpacing.xs,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: context.colors.summaryStatsBackground.withValues(alpha: 0.05),
        border: Border(
          top: BorderSide(
            color: context.colors.onSummaryCardMuted.withValues(alpha: 0.15),
            width: AppBorderWidth.thin,
          ),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: IncomeExpenseStat(
                icon: Icons.arrow_upward_rounded,
                label: context.l10n.totalIncome,
                amount: MoneyFormatter.format(incomeMinor),
                currency: currency,
                color: context.colors.summaryIncome,
              ),
            ),
            VerticalDivider(
              width: AppSpacing.lg * 2,
              thickness: AppDividerSize.thickness,
              color: context.colors.onSummaryCardMuted.withValues(alpha: 0.2),
            ),
            Expanded(
              child: IncomeExpenseStat(
                icon: Icons.arrow_downward_rounded,
                label: context.l10n.totalExpenses,
                amount: MoneyFormatter.format(expenseMinor),
                currency: currency,
                color: context.colors.summaryExpense,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

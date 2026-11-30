import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/home/presentation/views/widgets/spending_progress.dart';
import 'package:hesba/features/home/presentation/views/widgets/summary_card_header.dart';
import 'package:hesba/features/home/presentation/views/widgets/summary_card_statistics.dart';

class SummaryCard extends StatelessWidget {
  const new({
    super.key,
    required this.balanceMinor,
    required this.incomeMinor,
    required this.expenseMinor,
    required this.currency,
  });
  final int balanceMinor;
  final int incomeMinor;
  final int expenseMinor;
  final String currency;
  @override
  Widget build(BuildContext context) {
    //
    final hasIncome = incomeMinor > 0;
    final ratio = hasIncome
        ? (expenseMinor / incomeMinor).clamp(0.0, 1.0).toDouble()
        : 0.0;
    final spentPercent = (ratio * 100).round();
    final remainingPercent = 100 - spentPercent;
    //
    return Container(
      padding: EdgeInsets.only(top: 16),
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.colors.summaryCardBackground,
        borderRadius: BorderRadius.circular(AppRadius.summaryCard),
        border: Border.all(
          color: context.colors.summaryCardBorder,
          width: AppBorderWidth.thin,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: AppPadding.screen, child: SummaryCardHeader()),
          AppGap.vXs,
          Padding(
            padding: AppPadding.screen,

            child: Text(
              '4,250 ج.م',
              style: AppTextStyles.headline.copyWith(color: Colors.white),
            ),
          ),
          AppGap.vLg,
          SpendingProgress(
            progress: ratio,
            spentLabel: context.l10n.spentPercentOfIncome(spentPercent),
            remainingLabel: context.l10n.remainingPercent(remainingPercent),
          ),
          AppGap.vLg,
          SummaryCardStatistics(
            incomeMinor: incomeMinor,
            currency: currency,
            expenseMinor: expenseMinor,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/features/home/presentation/views/widgets/empty_transactions_view.dart';
import 'package:hesba/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:hesba/features/home/presentation/views/widgets/income_expense_overview.dart';
import 'package:hesba/features/home/presentation/views/widgets/month_selector.dart';
import 'package:hesba/features/home/presentation/views/widgets/transaction_category_filter.dart';
import 'package:hesba/features/home/presentation/views/widgets/transaction_item.dart';

class TransactionViewBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.screen,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildheader(context),
                AppGap.vSm,
                MonthSelector(
                  month: DateTime(2026, 11),
                  onPrevious: () {},
                  onNext: () {},
                ),
                AppGap.vLg,
                IncomeExpenseSummary(
                  incomeMinor: transactions.isEmpty ? 0 : 800000,
                  expenseMinor: transactions.isEmpty ? 0 : 375000,
                  currency: 'ج.م',
                ),
                AppGap.vXl,
                TransactionCategoryFilter(),
                AppGap.vLg,
              ],
            ),
          ),
          transactions.isEmpty
              ? SliverToBoxAdapter(child: EmptyTransactionsView())
              : SliverList.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    return TransactionItem(
                      transactionModel: transactions[index],
                    );
                  },
                ),
        ],
      ),
    );
  }

  Row _buildheader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(context.l10n.transactions, style: AppTextStyles.heading),
        Spacer(),
        Container(
          height: AppAvatarSize.medium,
          width: AppAvatarSize.medium,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.card,
            border: Border.all(color: context.colors.border),
          ),
          child: ThemedSvgIcon(
            lightIcon: AppAssets.searchLight,
            darkIcon: AppAssets.searchDark,
            width: 16.w,
            height: 16.h,
          ),
        ),
      ],
    );
  }
}

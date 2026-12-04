import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/widgets/section_header.dart';
import 'package:hesba/features/transactions/data/models/category_model.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/empty_transactions_view.dart';
import 'package:hesba/features/home/presentation/views/widgets/home_category_list.dart';
import 'package:hesba/features/home/presentation/views/widgets/month_selector.dart';
import 'package:hesba/features/home/presentation/views/widgets/summary_card.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_item.dart';
import 'package:hesba/generated/l10n.dart';

class HomeViewBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = getTransactions(context);
final categories = getCategories(context);
    return Padding(
      padding: AppPadding.screen,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppGap.vMd,
                MonthSelector(
                  month: DateTime(2026, 11),
                  onPrevious: () {},
                  onNext: () {},
                ),
                AppGap.vLg,
                SummaryCard(
                  balanceMinor: 425000,
                  incomeMinor: 800000,
                  expenseMinor: 375000,
                  currency: 'ج.م',
                ),
                AppGap.vXl,
                SectionHeader(
                  title: context.l10n.categories,
                  actionText: context.l10n.seeAll,
                  onActionTap: () {},
                ),
                AppGap.vSm,
                HomeCategoryList(categories: categories),
                AppGap.vXl,
                SectionHeader(
                  title: context.l10n.latestTransactions,
                  actionText: context.l10n.seeAll,
                  onActionTap: () {
                    StatefulNavigationShell.of(context).goBranch(1);
                  },
                ),
                AppGap.vMd,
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
          SliverToBoxAdapter(child: AppGap.vXl),
        ],
      ),
    );
  }
}

List<TransactionModel> getTransactions(BuildContext context) {
   final l10n = context.l10n;
  return[ TransactionModel(
    imageLight: AppAssets.foodLight,
    imageDark: AppAssets.foodDark,
    title: S.current.foodAndDrinks,
    subtitle: 'غداء عمل مطعم الفيروز',
    amount: '85 ج.م',
    time: '02:30 م',
    type: TransactionType.expense,
  ),
  TransactionModel(
    imageLight: AppAssets.transportLight,
    imageDark: AppAssets.transportDark,
    title: l10n.transportation,
    subtitle: 'أوبر إلى المكتب',
    amount: '55 ج.م',
    time: '03:30 م',
    type: TransactionType.expense,
  ),
  TransactionModel(
    imageLight: AppAssets.transportLight,
    imageDark: AppAssets.transportDark,
    title: l10n.transportation,
    subtitle: 'أوبر إلى المكتب',
    amount: '55 ج.م',
    time: '03:30 م',
    type: TransactionType.income,
  ),
];
 }
List<CategoryModel> getCategories(BuildContext context) {
  final l10n = context.l10n;

  return [
  CategoryModel(
    categoryId: '1',
    title: l10n.foodAndDrinks,
    totalAmount: '1,200 ج.م',
    imageLight: AppAssets.foodLight,
    imageDark: AppAssets.foodDark,
  ),
  CategoryModel(
    categoryId: '2',

    title:l10n.transportation,
    totalAmount: '450 ج.م',
    imageLight: AppAssets.transportLight,
    imageDark: AppAssets.transportDark,
  ),

  CategoryModel(
    categoryId: '3',
    title: l10n.bills,
    totalAmount: '800 ج.م',
    imageLight: AppAssets.invoicesLight,
    imageDark: AppAssets.invoicesDark,
  ),
  CategoryModel(
    categoryId: '4',
    title:l10n.shopping,
    totalAmount: '1,200 ج.م',
    imageLight: AppAssets.shoppingLight,
    imageDark: AppAssets.shoppingDark,
  ),
  CategoryModel(
    categoryId: '5',
    title:l10n.health,
    totalAmount: '1,200 ج.م',
    imageLight: AppAssets.healthLight,
    imageDark: AppAssets.healthDark,
  ),
  CategoryModel(
    categoryId: '6',
    title: l10n.entertainment,
    totalAmount: '1,200 ج.م',
    imageLight: AppAssets.entertainmentLight,
    imageDark: AppAssets.entertainmentDark,
  ),
  CategoryModel(
    categoryId: '7',
    title: l10n.education,
    totalAmount: '1,200 ج.م',
    imageLight: AppAssets.educationLight,
    imageDark: AppAssets.educationDark,
  ),
  CategoryModel(
    categoryId: '8',
    title: l10n.other,
    totalAmount: '1,200 ج.م',
    imageLight: AppAssets.otherLight,
    imageDark: AppAssets.otherDark,
  ),
];
}
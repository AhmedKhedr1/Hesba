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
  final categories = getCategories(context);

  return [
    TransactionModel(
      transactionId: '1',
      category: categories[0],
      note: 'غداء عمل مطعم الفيروز',
      amount: '85 ج.م',
      dateTime: DateTime(2026, 12, 6, 14, 30),
      type: TransactionType.expense,
    ),
    TransactionModel(
      transactionId: '2',
      category: categories[1],
      note: 'أوبر إلى المكتب',
      amount: '55 ج.م',
      dateTime: DateTime(2026, 12, 6, 15, 30),
      type: TransactionType.expense,
    ),
    TransactionModel(
      transactionId: '3',
      category: categories[8],
      note: 'راتب شهري',
      amount: '5000 ج.م',
      dateTime: DateTime(2026, 12, 6, 16, 30),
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
      imageLight: AppAssets.foodLight,
      imageDark: AppAssets.foodDark,
      totalAmount: '1,200 ج.م',
    ),
    CategoryModel(
      categoryId: '2',
      title: l10n.transportation,
      imageLight: AppAssets.transportLight,
      imageDark: AppAssets.transportDark,
      totalAmount: '450 ج.م',
    ),
    CategoryModel(
      categoryId: '3',
      title: l10n.bills,
      imageLight: AppAssets.invoicesLight,
      imageDark: AppAssets.invoicesDark,
      totalAmount: '800 ج.م',
    ),
    CategoryModel(
      categoryId: '4',
      title: l10n.shopping,
      imageLight: AppAssets.shoppingLight,
      imageDark: AppAssets.shoppingDark,
      totalAmount: '1,200 ج.م',
    ),
    CategoryModel(
      categoryId: '5',
      title: l10n.health,
      imageLight: AppAssets.healthLight,
      imageDark: AppAssets.healthDark,
      totalAmount: '1,200 ج.م',
    ),
    CategoryModel(
      categoryId: '6',
      title: l10n.entertainment,
      imageLight: AppAssets.entertainmentLight,
      imageDark: AppAssets.entertainmentDark,
      totalAmount: '1,200 ج.م',
    ),
    CategoryModel(
      categoryId: '7',
      title: l10n.education,
      imageLight: AppAssets.educationLight,
      imageDark: AppAssets.educationDark,
      totalAmount: '1,200 ج.م',
    ),
    CategoryModel(
      categoryId: '8',
      title: l10n.other,
      imageLight: AppAssets.otherLight,
      imageDark: AppAssets.otherDark,
      totalAmount: '1,200 ج.م',
    ),
    CategoryModel(
      categoryId: '9',
      title: l10n.income,
      imageLight: AppAssets.incomeLight,
      imageDark: AppAssets.incomeDark,
      totalAmount: '9000 ج.م',
    ),
  ];
}

import 'package:flutter/material.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_category_filter_item%20.dart';

class TransactionCategoryFilter extends StatefulWidget {
  const new({super.key});

  @override
  State<TransactionCategoryFilter> createState() =>
      _TransactionCategoryFilterState();
}

class _TransactionCategoryFilterState extends State<TransactionCategoryFilter> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
final categories = getCategories(context);
    return SizedBox(
      height: AppButtonSize.heightSmall,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          return TransactionCategoryFilterItem(
            categoryModel: categories[index],
            isSelected: isSelected,
            onTap: () {
              selectedIndex = index;
              setState(() {});
            },
          );
        },
      ),
    );
  }
}

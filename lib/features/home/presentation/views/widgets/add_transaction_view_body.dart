import 'package:flutter/material.dart';

import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/home/data/transaction_model.dart';
import 'package:hesba/features/home/presentation/views/widgets/add_transaction_view_body_header.dart';
import 'package:hesba/features/home/presentation/views/widgets/save_transaction_button.dart';

class AddTransactionViewBody extends StatefulWidget {
  const new({super.key});

  @override
  State<AddTransactionViewBody> createState() => _AddTransactionViewBodyState();
}

class _AddTransactionViewBodyState extends State<AddTransactionViewBody> {
  TransactionType selectedType = TransactionType.expense;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.screen,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                AppGap.vLg,
                AddTransactionViewBodyHeader(
                  selectedType: selectedType,
                  onChanged: (type) {
                    setState(() => selectedType = type);
                  },
                ),
                AppGap.vXl,
              ],
            ),
          ),

          SaveTransactionButton(onPressed: () {}),
        ],
      ),
    );
  }
}

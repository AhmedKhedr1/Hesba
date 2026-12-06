import 'package:flutter/material.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';

import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/delete_button.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/edit_button.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_details_header.dart';

class TransactionDetailsViewBody extends StatelessWidget {
  const new({super.key, required this.transactionModel});
  final TransactionModel transactionModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.screen,
      child: CustomScrollView(
        slivers: [
          TransactionDetailsHeader(transactionModel: transactionModel),
          Edit_button(),
          SliverToBoxAdapter(child: AppGap.vMd),
          DeleteButton(),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_details_view_body.dart';

class TransactionDetailsView extends StatelessWidget {
  const new({super.key, required this.transactionModel});
  final TransactionModel transactionModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(context.l10n.transactionDetails),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Row(children: [Expanded(child: Divider())]),
          Expanded(
            child: (TransactionDetailsViewBody(
              transactionModel: transactionModel,
            )),
          ),
        ],
      ),
    );
  }
}

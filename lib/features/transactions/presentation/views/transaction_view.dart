import 'package:flutter/material.dart';
import 'package:hesba/features/home/presentation/views/widgets/home_app_bar.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_view_body.dart';

class TransactionView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      body: Column(
        children: [
          Row(children: [Expanded(child: Divider())]),
          Expanded(child: TransactionViewBody()),
        ],
      ),
    );
  }
}

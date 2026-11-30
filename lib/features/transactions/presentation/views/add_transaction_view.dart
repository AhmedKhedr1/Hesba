import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/add_transaction_view_body.dart';
import 'package:hesba/generated/l10n.dart';

class AddTransactionView extends StatelessWidget {
  const AddTransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        title: Text(
          S.of(context).addTransaction,
          style: AppTextStyles.titleSmall,
        ),
      ),
      body: Column(
        children: [
          Row(children: [Expanded(child: Divider())]),
          Expanded(child: AddTransactionViewBody()),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/delete_button.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/edit_button.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_details_header.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_details_info_item.dart';
import 'package:intl/intl.dart';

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
          SliverToBoxAdapter(
            child: Column(
              children: [
                TransactionDetailsInfoItem(
                  title: context.l10n.category,
                  value: transactionModel.category.title,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(AppRadius.card),
                    topLeft: Radius.circular(AppRadius.card),
                  ),
                ),
                TransactionDetailsInfoItem(
                  title: context.l10n.date,
                  value: DateFormat(
                    'dd MMMM yyyy',
                    Localizations.localeOf(context).languageCode,
                  ).format(transactionModel.dateTime),
                ),
                TransactionDetailsInfoItem(
                  title: context.l10n.time,
                  value: DateFormat(
                    'hh:mm a',
                    Localizations.localeOf(context).languageCode,
                  ).format(transactionModel.dateTime),
                ),
                TransactionDetailsInfoItem(
                  title: context.l10n.note,
                  value: transactionModel.note ?? '',
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(AppRadius.card),
                    bottomLeft: Radius.circular(AppRadius.card),
                  ),
                ),
              ],
            ),
          ),
            SliverToBoxAdapter(child: AppGap.vXxl),
          Edit_button(),
          SliverToBoxAdapter(child: AppGap.vMd),
          DeleteButton(),
        ],
      ),
    );
  }
}

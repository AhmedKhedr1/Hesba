import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';

import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/add_transaction_view_body_header.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/category_grid.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/date_note_card.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/save_transaction_button.dart';
import 'package:hesba/features/transactions/presentation/views/widgets/transaction_amount_input.dart';
import 'package:intl/intl.dart';

class AddTransactionViewBody extends StatefulWidget {
  const new({super.key});

  @override
  State<AddTransactionViewBody> createState() => _AddTransactionViewBodyState();
}

class _AddTransactionViewBodyState extends State<AddTransactionViewBody> {
  TransactionType selectedType = TransactionType.expense;
  String? _selectedCategoryId = 'food';
  DateTime _date = DateTime.now();
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  /// "اليوم، 25 نوفمبر" / "أمس، 24 نوفمبر" / "23 نوفمبر"
  String _dateLabel(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(_date.year, _date.month, _date.day);

    // الرقم بالإنجليزي، واسم الشهر حسب اللغة
    final text =
        '${DateFormat.d('en').format(day)} ${DateFormat.MMMM(locale.toString()).format(day)}';

    final String? relative = day == today
        ? l10n.today
        : day == today.subtract(const Duration(days: 1))
        ? l10n.yesterday
        : null;

    if (relative == null) return text;
    final comma = locale.languageCode == 'ar' ? '، ' : ', ';
    return '$relative$comma$text';
  }

  @override
  Widget build(BuildContext context) {
    final categories = getCategories(context);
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
                AppGap.vLg,
                TransactionAmountInput(controller: TextEditingController()),
                AppGap.vXl,
                CategoryGrid(
                  title: context.l10n.category,
                  categories: categories,
                  selectedId: _selectedCategoryId,
                  onSelected: (c) =>
                      setState(() => _selectedCategoryId = c.categoryId),
                ),
                AppGap.vXl,
                DateNoteCard(
                  dateLabel: _dateLabel(context),
                  onDateTap: _pickDate,
                  noteController: _noteController,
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

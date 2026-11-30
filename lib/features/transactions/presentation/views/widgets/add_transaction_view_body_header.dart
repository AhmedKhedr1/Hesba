import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';

class AddTransactionViewBodyHeader extends StatelessWidget {
  const AddTransactionViewBodyHeader({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  final TransactionType selectedType;
  final ValueChanged<TransactionType> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;

    return Container(
      margin: EdgeInsets.only(bottom: 8.w),
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      width: double.infinity,
      height: 60.h,
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: colors.border, width: AppBorderWidth.thin),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTypeItem(
              context,
              type: TransactionType.income,
              label: l10n.income,
              icon: Icons.arrow_upward_rounded,
            ),
          ),
          Expanded(
            child: _buildTypeItem(
              context,
              type: TransactionType.expense,
              label: l10n.expense,
              icon: Icons.arrow_downward_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeItem(
    BuildContext context, {
    required TransactionType type,
    required String label,
    required IconData icon,
  }) {
    final colors = context.colors;
    final isSelected = selectedType == type;

    final selectedColor = type == TransactionType.income
        ? colors.income
        : colors.expense;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onChanged(type),
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: AppInputSize.heightSmall,
          decoration: BoxDecoration(
            color: isSelected
                ? selectedColor.withValues(alpha: 0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isSelected ? selectedColor : colors.textSecondary,
                ),
              ),
              AppGap.hXs,
              Icon(
                icon,
                size: 20.sp,
                color: isSelected ? selectedColor : colors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

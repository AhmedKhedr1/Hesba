import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

class DateNoteCard extends StatelessWidget {
  const DateNoteCard({
    super.key,
    required this.dateLabel,
    required this.onDateTap,
    required this.noteController,
    this.onNoteChanged,
  });

  final String dateLabel;
  final VoidCallback onDateTap;
  final TextEditingController noteController;
  final ValueChanged<String>? onNoteChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;

    return Container(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: colors.border, width: AppBorderWidth.thin),
      ),
      child: Column(
        children: [
          Semantics(
            button: true,
            label: '${l10n.date}: $dateLabel',
            excludeSemantics: true,
            child: InkWell(
              onTap: onDateTap,
              child: Padding(
                padding: AppPadding.categoryTile,
                child: Row(
                  children: [
                    const _RowIcon(icon: Icons.calendar_today_outlined),
                    AppGap.hMd,
                    Text(
                      l10n.date,
                      style: AppTextStyles.body.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(dateLabel, style: AppTextStyles.bodyMedium),
                    AppGap.hXs,
                    Icon(
                      Icons.chevron_right,
                      size: AppIconSize.large,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(
            height: AppDividerSize.thickness,
            thickness: AppDividerSize.thickness,
            color: colors.border,
          ),

          Padding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: 14.w,
              vertical: 4.h,
            ),
            child: Row(
              children: [
                const _RowIcon(icon: Icons.edit_note_rounded),
                AppGap.hMd,
                Expanded(
                  child: TextField(
                    textDirection: TextDirection.ltr,
                    controller: noteController,
                    onChanged: onNoteChanged,
                    maxLength: 80,
                    buildCounter: (
                      context, {
                      required currentLength,
                      required isFocused,
                      required maxLength,
                    }) => null,
                    textInputAction: TextInputAction.done,
                    style: AppTextStyles.body,
                    decoration: InputDecoration(
                      hintText: l10n.addNoteHint,
                      hintStyle: AppTextStyles.body.copyWith(
                        color: colors.textSecondary,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RowIcon extends StatelessWidget {
  const _RowIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: AppComponentSize.statIconCircle,
      height: AppComponentSize.statIconCircle,
      decoration: BoxDecoration(shape: BoxShape.circle, color: colors.border),
      child: Icon(icon, size: AppIconSize.medium, color: colors.textSecondary),
    );
  }
}

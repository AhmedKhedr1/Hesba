// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/themes/theme_mode_provider.dart';

class ThemeModeDialog extends ConsumerWidget {
  const ThemeModeDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMode = ref.watch(themeModeProvider);
    final colors = context.colors;

    return AlertDialog(
      backgroundColor: colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      title: Text(
        context.l10n.chooseTheme,
        style: AppTextStyles.title.copyWith(color: colors.textPrimary),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 8.h),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ThemeOption(
            title: context.l10n.systemTheme,
            value: ThemeMode.system,
            selectedMode: selectedMode,
          ),
          _ThemeOption(
            title: context.l10n.lightTheme,
            value: ThemeMode.light,
            selectedMode: selectedMode,
          ),
          _ThemeOption(
            title: context.l10n.darkTheme,
            value: ThemeMode.dark,
            selectedMode: selectedMode,
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends ConsumerWidget {
  const _ThemeOption({
    required this.title,
    required this.value,
    required this.selectedMode,
  });

  final String title;
  final ThemeMode value;
  final ThemeMode selectedMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;

    return RadioListTile<ThemeMode>(
      value: value,
      groupValue: selectedMode,
      activeColor: colors.primary,
      title: Text(
        title,
        style: AppTextStyles.body.copyWith(color: colors.textPrimary),
      ),
      onChanged: (mode) async {
        if (mode == null) return;

        await ref.read(themeModeProvider.notifier).setThemeMode(mode);

        if (context.mounted) {
          Navigator.of(context).pop();
        }
      },
    );
  }
}

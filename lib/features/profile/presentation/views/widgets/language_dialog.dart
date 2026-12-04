import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/profile/presentation/providers/locale_provider.dart';

class LanguageDialog extends ConsumerWidget {
  const LanguageDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLocale = ref.watch(localeProvider);
    final colors = context.colors;

    return AlertDialog(
      backgroundColor: colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      title: Text(
        context.l10n.chooseLanguage,
        style: AppTextStyles.title.copyWith(
          color: colors.textPrimary,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 8.h),
      content: RadioGroup<Locale>(
        groupValue: selectedLocale,
        onChanged: (newLocale) async {
          if (newLocale == null) return;

          await ref.read(localeProvider.notifier).setLocale(newLocale);

          if (context.mounted) {
            Navigator.of(context).pop();
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              title: context.l10n.arabic,
              locale: const Locale('ar', 'EG'),
            ),
            _LanguageOption(
              title: context.l10n.english,
              locale: const Locale('en'),
            ),
          ],
        ),
      ),
    );
  }
}
class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.title,
    required this.locale,
  });

  final String title;
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return RadioListTile<Locale>(
      value: locale,
      activeColor: colors.primary,
      title: Text(
        title,
        style: AppTextStyles.body.copyWith(
          color: colors.textPrimary,
        ),
      ),
    );
  }
}
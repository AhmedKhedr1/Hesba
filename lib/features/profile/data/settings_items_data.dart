import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/routes/app_routes.dart';
import 'package:hesba/features/profile/data/models/settings_item_model.dart';
import 'package:hesba/features/profile/presentation/views/widgets/delete_account_dialog.dart';
import 'package:hesba/features/profile/presentation/views/widgets/language_dialog.dart';
import 'package:hesba/features/profile/presentation/views/widgets/theme_mode_dialog.dart';

class SettingsItemsData {
  SettingsItemsData._();
  static List<SettingsItemModel> getAboutAppSettings(BuildContext context) {
    return [
      SettingsItemModel(
        imageLight: AppAssets.termsLight,
        imageDark: AppAssets.termsDark,
        title: context.l10n.termsAndConditions,
        onTap: () {
          GoRouter.of(context).push(AppRoutes.termsAndConditions);
        },
      ),
      SettingsItemModel(
        imageLight: AppAssets.policyLight,
        imageDark: AppAssets.policyDark,
        title: context.l10n.privacyPolicy,
        onTap: () {
          GoRouter.of(context).push(AppRoutes.privacyPolicyView);
        },
      ),
      // SettingsItemModel(
      //   imageLight: AppAssets.contactusLight,
      //   imageDark: AppAssets.contactusDark,
      //   title: context.l10n.contactUs,
      //   onTap: () {
      //   },
      // ),
    ];
  }

  static List<SettingsItemModel> getPreferencesSettings(BuildContext context) {
    return [
      SettingsItemModel(
        imageLight: AppAssets.themeLight,
        imageDark: AppAssets.themeDark,
        title: context.l10n.theme,
        onTap: () {
          showDialog(context: context, builder: (_) => const ThemeModeDialog());
        },
      ),
      SettingsItemModel(
        imageLight: AppAssets.languageLight,
        imageDark: AppAssets.languageDark,
        title: context.l10n.language,
        onTap: () {
          showDialog(context: context, builder: (_) => const LanguageDialog());
        },
      ),
    ];
  }

  static List<SettingsItemModel> getAccountSettings(
    BuildContext context, {
    required VoidCallback onDeleteAccount,
  }) {
    return [
      SettingsItemModel(
        imageLight: AppAssets.deleteLight,
        imageDark: AppAssets.deleteDark,
        title: context.l10n.deleteAccount,
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => DeleteAccountDialog(onConfirm: onDeleteAccount),
          );
        },
        color: context.colors.logout,
      ),
    ];
  }
}

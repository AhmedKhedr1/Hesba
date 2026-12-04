import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/profile/data/settings_items_data.dart';
import 'package:hesba/features/profile/presentation/views/widgets/logout_button.dart';
import 'package:hesba/features/profile/presentation/views/widgets/profile_header.dart';
import 'package:hesba/features/profile/presentation/views/widgets/settings_group.dart';

class ProfileViewBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.screen,
      child: CustomScrollView(
        slivers: [
          Profile_Header(),
          SettingsGroup(
            title: context.l10n.settings,
            items: SettingsItemsData.getPreferencesSettings(context),
          ),
          SettingsGroup(
            title: context.l10n.account,
            items: SettingsItemsData.getAccountSettings(context),
          ),
          SettingsGroup(
            title: context.l10n.aboutApp,
            items: SettingsItemsData.getAboutAppSettings(context),
          ),
          SliverToBoxAdapter(child: AppGap.vXl),
          LogoutButton(),
          SliverToBoxAdapter(child: AppGap.vXxl),
        ],
      ),
    );
  }
}

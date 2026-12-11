import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/Auth/presentation/providers/delete_user/delete_user_notifier.dart';
import 'package:hesba/features/profile/data/settings_items_data.dart';
import 'package:hesba/features/profile/presentation/views/widgets/logout_button.dart';
import 'package:hesba/features/profile/presentation/views/widgets/profile_header.dart';
import 'package:hesba/features/profile/presentation/views/widgets/settings_group.dart';

class ProfileViewBody extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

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
            items: SettingsItemsData.getAccountSettings(
              context,
              onDeleteAccount: () {
                ref.read(deleteUserProvider.notifier).deleteUser();
              },
            ),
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

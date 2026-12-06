import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/features/Auth/presentation/providers/auth_dependencies.dart';
import 'package:hesba/features/Auth/presentation/providers/delete_user/delete_user_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/delete_user/delete_user_state.dart';
import 'package:hesba/features/profile/data/settings_items_data.dart';
import 'package:hesba/features/profile/presentation/views/widgets/logout_button.dart';
import 'package:hesba/features/profile/presentation/views/widgets/profile_header.dart';
import 'package:hesba/features/profile/presentation/views/widgets/reauthentication_dialog.dart';
import 'package:hesba/features/profile/presentation/views/widgets/settings_group.dart';

class ProfileViewBody extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<DeleteUserState>(deleteUserProvider, (previous, next) {
      if (next is DeleteUserStateFailure) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(next.errMessage)));

        ref.read(deleteUserProvider.notifier).resetState();
      }

      if (next is DeleteUserStateRequiresReauthentication) {
        final providers = ref.read(authRepoProvider).getUserProviders();

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) {
            return ReauthenticationDialog(
              providers: providers,
              onPasswordSubmit: (password) {
                ref
                    .read(deleteUserProvider.notifier)
                    .reauthenticateWithPassword(password: password);
              },
              onGoogleSubmit: () {
                ref
                    .read(deleteUserProvider.notifier)
                    .reauthenticateWithGoogle();
              },
              onCancel: () {
                Navigator.pop(dialogContext);
                ref.read(deleteUserProvider.notifier).resetState();
              },
            );
          },
        );
      }

      if (next is DeleteUserStateSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.accountDeletedSuccessfully)),
        );
      }
    });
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

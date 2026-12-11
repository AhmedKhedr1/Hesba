import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/helpers/snack_bar_helper.dart';
import 'package:hesba/features/Auth/presentation/providers/auth_dependencies.dart';
import 'package:hesba/features/Auth/presentation/providers/delete_user/delete_user_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/delete_user/delete_user_state.dart';
import 'package:hesba/features/Auth/presentation/providers/sign_out/sign_out_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/sign_out/sign_out_state.dart';
import 'package:hesba/features/profile/presentation/views/widgets/reauthentication_dialog.dart';

class ProfileViewListener extends ConsumerWidget {
  const new({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<DeleteUserState>(deleteUserProvider, (previous, next) {
      if (next is DeleteUserStateFailure) {
        SnackBarHelper.show(
          context,
          title: context.l10n.error,
          message: next.errMessage,
          type: AppSnackBarType.error,
        );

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
        SnackBarHelper.show(
          context,
          title: context.l10n.success,
          message: context.l10n.accountDeletedSuccessfully,
          type: AppSnackBarType.success,
        );
      }
    });
    ref.listen<SignOutState>(signOutProvider, (previous, next) {
      if (next is SignOutFailure) {
        SnackBarHelper.show(
          context,
          title: context.l10n.error,
          message: next.errMessage,
          type: AppSnackBarType.error,
        );
      }
      if (next is SignOutSuccess) {
        SnackBarHelper.show(
          context,
          title: context.l10n.success,
          message: context.l10n.logoutSuccessfully,
          type: AppSnackBarType.success,
        );
      }
    });
    return child;
  }
}

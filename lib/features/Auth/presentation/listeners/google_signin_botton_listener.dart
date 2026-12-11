import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/helpers/snack_bar_helper.dart';
import 'package:hesba/features/Auth/presentation/providers/google_sign_in/google_sign_in_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/google_sign_in/google_sign_in_state.dart';

class GoogleSigninBottonListener extends ConsumerWidget {
  const new({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<GoogleSignInState>(googleSignInProvider, (previous, next) {
      switch (next) {
        case GoogleSignInFailure(:final errMessage):
          SnackBarHelper.show(
            context,

            title: context.l10n.error,
            message: errMessage,
            type: AppSnackBarType.error,
          );
        case GoogleSignInSuccess():
          SnackBarHelper.show(
            context,
            title: context.l10n.success,
            message: context.l10n.loginSuccessfully,
            type: AppSnackBarType.success,
          );

        case GoogleSignInInitial():
        case GoogleSignInLoading():
          break;
      }
    });
    return child;
  }
}

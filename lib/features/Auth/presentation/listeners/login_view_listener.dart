import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/helpers/snack_bar_helper.dart';
import 'package:hesba/features/Auth/presentation/providers/login/login_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/login/login_state.dart';

class LoginViewListener extends ConsumerWidget {
  const new({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<LoginState>(loginProvider, (previous, next) {
      switch (next) {
        case LoginFailure(:final errMessage):
          SnackBarHelper.show(context, errMessage);
        case LoginSuccess():
          SnackBarHelper.show(context, context.l10n.loginSuccessfully);

        case LoginInitial():
        case LoginLoading():
          break;
      }
    });
    return child;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/helpers/snack_bar_helper.dart';
import 'package:hesba/features/Auth/presentation/providers/sign_up/sign_up_notifier.dart';
import 'package:hesba/features/Auth/presentation/providers/sign_up/sign_up_state.dart';

class SignupViewListener extends ConsumerWidget {
  const SignupViewListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<SignUpState>(signUpProvider, (previous, next) {
      switch (next) {
        case SignUpFailure(:final errMessage):
          SnackBarHelper.show(
            context,
            title: context.l10n.error,
            message: errMessage,
            type: AppSnackBarType.error,
          );

        case SignUpSuccess():
          SnackBarHelper.show(
            context,
            title: context.l10n.success,
            message: context.l10n.accountCreatedSuccessfully,
            type: AppSnackBarType.success,
          );

        case SignUpInitial():
        case SignUpLoading():
          break;
      }
    });

    return child;
  }
}

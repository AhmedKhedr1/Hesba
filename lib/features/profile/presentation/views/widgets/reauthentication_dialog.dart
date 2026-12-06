import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

class ReauthenticationDialog extends StatefulWidget {
  const ReauthenticationDialog({
    super.key,
    required this.providers,
    required this.onPasswordSubmit,
    required this.onGoogleSubmit,
    required this.onCancel,
  });

  final List<String> providers;
  final ValueChanged<String> onPasswordSubmit;
  final VoidCallback onGoogleSubmit;
  final VoidCallback onCancel;

  @override
  State<ReauthenticationDialog> createState() => _ReauthenticationDialogState();
}

class _ReauthenticationDialogState extends State<ReauthenticationDialog> {
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final canUsePassword = widget.providers.contains('password');
    final canUseGoogle = widget.providers.contains('google.com');

    return AlertDialog(
      backgroundColor: colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      title: Text(
        context.l10n.verifyYourIdentity,

        textAlign: TextAlign.center,
        style: AppTextStyles.title.copyWith(color: colors.textPrimary),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.l10n.reauthenticationMessage,

            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: colors.textSecondary),
          ),
          AppGap.vLg,

          if (canUsePassword) ...[
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                hintText: context.l10n.password,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),
            AppGap.vMd,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final password = _passwordController.text.trim();

                  if (password.isEmpty) return;

                  widget.onPasswordSubmit(password);
                },
                child: Text(context.l10n.continueWithPassword),
              ),
            ),
          ],

          if (canUseGoogle) ...[
            AppGap.vSm,
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: widget.onGoogleSubmit,
                child: Text(context.l10n.continueWithGoogle),
              ),
            ),
          ],

          if (!canUsePassword && !canUseGoogle)
            Text(context.l10n.noSupportedSignInMethod),

          AppGap.vSm,
          TextButton(
            onPressed: widget.onCancel,
            child: Text(context.l10n.cancel),
          ),
        ],
      ),
    );
  }
}

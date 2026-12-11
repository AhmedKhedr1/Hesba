import 'package:flutter/material.dart';
import 'package:hesba/features/Auth/presentation/listeners/signup_view_listener.dart';
import 'package:hesba/features/Auth/presentation/views/widgets/sign_up_view_body.dart';

class SignUpView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const SignupViewListener(child: Scaffold(body: SignUpViewBody()));
  }
}

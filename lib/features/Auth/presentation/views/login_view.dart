import 'package:flutter/material.dart';
import 'package:hesba/features/Auth/presentation/listeners/login_view_listener.dart';
import 'package:hesba/features/Auth/presentation/views/widgets/login_view_body.dart';

class LoginView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginViewListener(child: Scaffold(body: LoginViewBody()));
  }
}

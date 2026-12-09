import 'package:flutter/material.dart';
import '../widgets/sign_up_view_body_background.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(body: SignUpViewBodyBackground()));
  }
}

import 'package:e_commerce/features/auth/presentation/widgets/sign_in_view_body_background.dart';
import 'package:flutter/material.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(body: SignInViewBodyBackground()));
  }
}

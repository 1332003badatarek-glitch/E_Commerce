import 'package:e_commerce/core/routing/routes_names.dart';
import 'package:e_commerce/features/auth/presentation/widgets/login_text_widget.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_in_form.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_in_or_sign_up_option_widget.dart';
import 'package:flutter/material.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: MediaQuery.sizeOf(context).height * 1 / 3),
        LoginTextWidget(),
        const SizedBox(height: 10),
        SignInForm(),
        SizedBox(height: 20),
        SignInOrSignUpOptionWidget(
          text: 'Need to create account? ',
          option: 'Sign up',
          onTap: () => Navigator.pushNamed(context, RoutesNames.signUpView),
        ),
      ],
    );
  }
}

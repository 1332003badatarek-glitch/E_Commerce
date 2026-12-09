import 'package:e_commerce/core/routing/app_router.dart';
import 'package:e_commerce/core/routing/routes_names.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_in_or_sign_up_option_widget.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_up_form.dart';
import 'package:flutter/material.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 5, left: 30),
          child: Text(
            'Create\nAccount',
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        const SizedBox(height: 20),
        const SignUpForm(),
        const SizedBox(height: 20),
        SignInOrSignUpOptionWidget(
          text: 'Already have an account? ',
          option: 'Sign in',
          onTap: () => Navigator.pushNamed(context, RoutesNames.signInView),
        ),
      ],
    );
  }
}

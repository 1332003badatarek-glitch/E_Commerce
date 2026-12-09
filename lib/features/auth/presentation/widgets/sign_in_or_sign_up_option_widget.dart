import 'package:flutter/material.dart';

class SignInOrSignUpOptionWidget extends StatelessWidget {
  final String text;
  final String option;
  final void Function()? onTap;
  const SignInOrSignUpOptionWidget({
    super.key,
    required this.text,
    required this.option,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text, style: Theme.of(context).textTheme.titleMedium),
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              option,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

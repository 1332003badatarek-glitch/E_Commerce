import 'package:flutter/material.dart';

class LoginTextWidget extends StatelessWidget {
  const LoginTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, left: 20),
      child: Column(
        children: [
          Text('Login', style: Theme.of(context).textTheme.displayLarge),
          SizedBox(height: 10),
          Text(
            'Good to see you back!',
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.copyWith(fontWeight: FontWeight.normal),
          ),
        ],
      ),
    );
  }
}

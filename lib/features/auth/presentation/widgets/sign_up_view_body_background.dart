import 'package:e_commerce/core/helpers/app_constants.dart';
import 'package:e_commerce/core/widgets/bubbles_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'Sign_Up_View_Body.dart';

class SignUpViewBodyBackground extends StatelessWidget {
  const SignUpViewBodyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return BubblesBackground(
      bubbles: [
        // Top-left light blue blob
        Positioned(
          top: -163,
          left: -75,
          width: 303,
          height: 375,
          child: SvgPicture.asset(
            AppConstants.signUpTopLeftBubble,
            fit: BoxFit.contain,
          ),
        ),
        // Right royal blue blob
        Positioned(
          top: 41,
          right: -152,
          width: 244,
          height: 267,
          child: SvgPicture.asset(
            AppConstants.signUpTopRightBubble,
            fit: BoxFit.contain,
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: SingleChildScrollView(child: SafeArea(child: SignUpViewBody())),
      ),
    );
  }
}

import 'package:e_commerce/core/helpers/app_constants.dart';
import 'package:e_commerce/core/widgets/bubbles_background.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_in_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SignInViewBodyBackground extends StatelessWidget {
  const SignInViewBodyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return BubblesBackground(
      bubbles: [
        // Top-left light blue blob
        Positioned(
          top: -50,
          left: 0,
          width: 335,
          height: 400,
          child: SvgPicture.asset(
            AppConstants.signInTopLeftBubble,
            fit: BoxFit.contain,
          ),
        ),
        // Right royal blue blob
        Positioned(
          top: 220,
          right: -73,
          width: 230,
          height: 185,
          child: SvgPicture.asset(
            AppConstants.signInMiddleRightBubble,
            fit: BoxFit.contain,
          ),
        ),
        Positioned(
          bottom: 0,
          right: -30,
          width: 300,
          height: 310,

          child: SvgPicture.asset(
            AppConstants.signInBottomRightBubble,
            fit: BoxFit.contain,
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.only(top: 45),
        child: SingleChildScrollView(child: SafeArea(child: SignInViewBody())),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/helpers/app_constants.dart';
import '../../../../core/widgets/bubbles_background.dart';

class MainLayoutViewBackground extends StatelessWidget {
  final Widget child;
  const MainLayoutViewBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BubblesBackground(
      bubbles: [
        Positioned(
          top: 0,
          right: -15,
          child: SvgPicture.asset(AppConstants.homeTopRightLightBubble),
        ),
        Positioned(
          top: -15,
          right: -35,
          child: SvgPicture.asset(AppConstants.homeTopRightPrimaryBubble),
        ),
      ],

      child: child,
    );
  }
}

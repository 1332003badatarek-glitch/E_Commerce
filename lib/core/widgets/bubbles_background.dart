import 'package:flutter/material.dart';

class BubblesBackground extends StatelessWidget {
  final List<Widget> bubbles;
  final Widget child;

  const BubblesBackground({
    super.key,
    required this.bubbles,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(fit: StackFit.expand, children: [...bubbles, child]);
  }
}

import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class CustomCartIcon extends StatelessWidget {
  const CustomCartIcon({
    super.key,
    required this.bottomPadding,
    required this.onTap,
    required this.isCartSelected,
  });

  final double bottomPadding;
  final ValueChanged<int> onTap;
  final bool isCartSelected;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: bottomPadding + 22,
      child: GestureDetector(
        onTap: () => onTap(2),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCartSelected ? Colors.black : AppColors.primary,
            boxShadow: [
              BoxShadow(
                color: (isCartSelected ? Colors.black : AppColors.primary)
                    .withValues(alpha: 0.35),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Icon(
            isCartSelected ? Iconsax.shopping_cart_copy : Iconsax.shopping_cart,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}

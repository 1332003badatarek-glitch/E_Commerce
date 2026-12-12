import 'package:e_commerce/core/theme/theme_context_extension.dart';
import 'package:e_commerce/features/layout/presentation/widgets/custom_cart_icon.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'nav_item_widget.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    const double barHeight = 68;
    final bool isCartSelected = currentIndex == 2;
    final colorScheme = context.colorScheme;

    return SizedBox(
      height: barHeight + bottomPadding + 24,
      child: Stack(
        clipBehavior: Clip.antiAlias,
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: barHeight + bottomPadding,
            padding: EdgeInsets.only(
              bottom: bottomPadding,
              left: 12,
              right: 12,
            ),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(35),
              ),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withValues(alpha: 0.1),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // 0: Home
                NavItemWidget(
                  activeIcon: Iconsax.home_1_copy,
                  inactiveIcon: Iconsax.home_1,
                  isSelected: currentIndex == 0,
                  onTap: () => onTap(0),
                ),
                // 1: Categories
                NavItemWidget(
                  activeIcon: Iconsax.category_copy,
                  inactiveIcon: Iconsax.category,
                  isSelected: currentIndex == 1,
                  onTap: () => onTap(1),
                ),
                const SizedBox(width: 64),
                // 3: Wishlist
                NavItemWidget(
                  activeIcon: Iconsax.heart_copy,
                  inactiveIcon: Iconsax.heart,
                  isSelected: currentIndex == 3,
                  onTap: () => onTap(3),
                ),
                // 4: Profile
                NavItemWidget(
                  activeIcon: Iconsax.user_copy,
                  inactiveIcon: Iconsax.user,
                  isSelected: currentIndex == 4,
                  onTap: () => onTap(4),
                ),
              ],
            ),
          ),

          CustomCartIcon(
            bottomPadding: bottomPadding,
            onTap: onTap,
            isCartSelected: isCartSelected,
          ),
        ],
      ),
    );
  }
}

import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:e_commerce/features/layout/cubits/Navigation/navigation_cubit.dart';
import 'package:e_commerce/features/layout/presentation/widgets/nav_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class CustomBottomAppBar extends StatelessWidget {
  const CustomBottomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 12.0,
      color: AppColors.whiteFirst,
      clipBehavior: Clip.antiAlias,
      child: BlocBuilder<NavigationCubit, int>(
        builder: (context, currentIndex) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              NavItem(
                icon: FontAwesomeIcons.house,
                label: 'Home',
                isSelected: currentIndex == 0,
                onTap: () => context.read<NavigationCubit>().changePage(0),
              ),
              NavItem(
                icon: FontAwesomeIcons.heart,
                label: 'Wishlist',
                isSelected: currentIndex == 1,
                onTap: () => context.read<NavigationCubit>().changePage(1),
              ),
              const SizedBox(width: 40),
              NavItem(
                icon: FontAwesomeIcons.magnifyingGlass,
                label: 'Search',
                isSelected: currentIndex == 2,
                onTap: () => context.read<NavigationCubit>().changePage(2),
              ),
              NavItem(
                icon: Icons.settings_outlined,
                label: 'Setting',
                isSelected: currentIndex == 3,
                onTap: () => context.read<NavigationCubit>().changePage(3),
              ),
            ],
          );
        },
      ),
    );
  }
}

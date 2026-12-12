import 'package:e_commerce/features/layout/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:e_commerce/features/products/presentation/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/navigation_cubit/navigation_cubit.dart';

class MainLayoutView extends StatelessWidget {
  const MainLayoutView({super.key});

  static const List<Widget> _screens = [
    HomeView(),
    Scaffold(body: Center(child: Text('Wishlist View'))),
    Scaffold(body: Center(child: Text('Cart View'))),
    Scaffold(body: Center(child: Text('Categories View'))),
    Scaffold(body: Center(child: Text('Profile View'))),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          body: IndexedStack(index: currentIndex, children: _screens),
          extendBody: true,
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: currentIndex,
            onTap: (index) => context.read<NavigationCubit>().changeTab(index),
          ),
        );
      },
    );
  }
}

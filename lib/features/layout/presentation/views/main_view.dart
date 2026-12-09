// import 'package:e_commerce/core/routing/app_router.dart';
// import 'package:e_commerce/features/layout/cubits/Navigation/navigation_cubit.dart';
// import 'package:e_commerce/features/layout/presentation/widgets/cart.dart';
// import 'package:e_commerce/features/layout/presentation/widgets/custom_bottom_nav_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class MainView extends StatelessWidget {
//   const MainView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBody: true,
//       bottomNavigationBar: CustomBottomAppBar(),
//       floatingActionButton: Cart(),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       body: BlocBuilder<NavigationCubit, int>(
//         builder: (context, index) {
//           return IndexedStack(
//             index: index,
//             children: [
//               AppRouter.buildHomeTab(),
//               //todo more taps
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}

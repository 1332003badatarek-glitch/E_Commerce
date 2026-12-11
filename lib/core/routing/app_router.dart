import 'package:e_commerce/core/di/service_locator.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_in/sign_in_cubit.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_up/sign_up_cubit.dart';
import 'package:e_commerce/features/auth/presentation/views/sign_in_view.dart';
import 'package:e_commerce/features/auth/presentation/views/sign_up_view.dart';
import 'package:e_commerce/features/layout/presentation/manager/navigation_cubit/navigation_cubit.dart';
import 'package:e_commerce/features/layout/presentation/views/main_layout_view.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/core/routing/routes_names.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesNames.signUpView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<SignUpCubit>(),
            child: const SignUpView(),
          ),
        );
      case RoutesNames.signInView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<SignInCubit>(),
            child: const SignInView(),
          ),
        );
      case RoutesNames.mainLayoutView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<NavigationCubit>(),
            child: const MainLayoutView(),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}

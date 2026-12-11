import 'package:e_commerce/core/di/service_locator.dart';
import 'package:e_commerce/core/helpers/app_constants.dart';
import 'package:e_commerce/core/routing/app_router.dart';
import 'package:e_commerce/core/routing/routes_names.dart';
import 'package:e_commerce/core/theme/app_theme.dart';
import 'package:e_commerce/features/auth/domain/use_cases/check_auth_status_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await setupServiceLocator();
  final bool isLoggedIn = await getIt<CheckAuthStatusUseCase>().call();
  FlutterNativeSplash.remove();
  runApp(
    Eshop(
      initialRoute: isLoggedIn
          ? RoutesNames.mainLayoutView
          : RoutesNames.signInView,
    ),
  );
}

class Eshop extends StatelessWidget {
  final String initialRoute;
  const Eshop({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        overscroll: false,
      ),
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,

      theme: AppTheme.lightTheme,
      initialRoute: initialRoute,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}

import 'package:e_commerce/core/helpers/app_snack_bar.dart';
import 'package:e_commerce/core/routing/routes_names.dart';
import 'package:e_commerce/core/widgets/custom_button.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_in/sign_in_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInFormSubmitBuilder extends StatelessWidget {
  final void Function() submit;

  const SignInFormSubmitBuilder({super.key, required this.submit});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state is SignInSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesNames.mainLayoutView,
            (route) => false,
          );
          AppSnackBar.showSuccess(context, 'Welcome back');
        } else if (state is SignInFailure) {
          AppSnackBar.showError(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        final isLoading = state is SignInLoading;

        return CustomButton(
          text: 'Done',
          isLoading: isLoading,
          onPressed: isLoading ? null : submit,
        );
      },
    );
  }
}

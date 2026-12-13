import 'package:e_commerce/core/widgets/app_snack_bar.dart';
import 'package:e_commerce/core/routing/routes_names.dart';
import 'package:e_commerce/core/widgets/custom_button.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_up/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpFormSubmitBuilder extends StatelessWidget {
  final void Function() submit;
  const SignUpFormSubmitBuilder({super.key, required this.submit});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesNames.mainLayoutView,
            (route) => false,
          );
          AppSnackBar.showSuccess(context, 'Account created with successful');
        } else if (state is SignUpFailure) {
          AppSnackBar.showError(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        final isLoading = state is SignUpLoading;

        return CustomButton(
          text: 'Done',
          isLoading: isLoading,
          onPressed: isLoading ? null : submit,
        );
      },
    );
  }
}

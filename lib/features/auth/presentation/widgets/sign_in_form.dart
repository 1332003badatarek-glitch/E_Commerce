import 'package:e_commerce/core/helpers/app_validators.dart';
import 'package:e_commerce/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce/core/widgets/password_text_form_field.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_in/sign_in_cubit.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_in_form_submit_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      context.read<SignInCubit>().signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            CustomTextFormField(
              controller: _emailController,
              hintText: 'Email',
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: AppValidators.validateEmail,
            ),
            const SizedBox(height: 12),
            PasswordTextFormField(
              controller: _passwordController,
              hintText: 'Password',
              textInputAction: TextInputAction.done,
              validator: AppValidators.validatePassword,
            ),
            const SizedBox(height: 12),
            SignInFormSubmitBuilder(submit: _submitForm),
          ],
        ),
      ),
    );
  }
}

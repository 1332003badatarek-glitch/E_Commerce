import 'package:e_commerce/core/helpers/app_validators.dart';
import 'package:e_commerce/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce/core/widgets/password_text_form_field.dart';
import 'package:e_commerce/core/widgets/phone_text_form_field.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_up/sign_up_cubit.dart';
import 'package:e_commerce/features/auth/presentation/widgets/sign_up_form_submit_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<SignUpCubit>().signUp(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        rePassword: _confirmPasswordController.text,
        phone: _phoneController.text.trim(),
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
              controller: _nameController,
              hintText: 'Name',
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              validator: (value) =>
                  AppValidators.validateRequired(value, 'name'),
            ),
            const SizedBox(height: 12),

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
              textInputAction: TextInputAction.next,
              validator: AppValidators.validatePassword,
            ),
            const SizedBox(height: 12),

            PasswordTextFormField(
              controller: _confirmPasswordController,
              hintText: 'Confirm Password',
              textInputAction: TextInputAction.next,
              validator: (value) => AppValidators.validateConfirmPassword(
                value,
                _passwordController.text,
              ),
            ),
            const SizedBox(height: 12),
            PhoneTextFormField(
              controller: _phoneController,
              hintText: 'Your number',
              textInputAction: TextInputAction.done,
              validator: AppValidators.validatePhone,
            ),
            const SizedBox(height: 44),
            SignUpFormSubmitBuilder(submit: _submitForm),
          ],
        ),
      ),
    );
  }
}

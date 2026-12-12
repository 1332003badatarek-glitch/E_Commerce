import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../theme/theme_context_extension.dart';
import 'custom_text_form_field.dart';

class PasswordTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final FocusNode? focusNode;
  final Iterable<String>? autofillHints;
  final bool enabled;

  const PasswordTextFormField({
    super.key,
    this.controller,
    this.hintText = 'Password',
    this.labelText,
    this.validator,
    this.textInputAction = TextInputAction.done,
    this.onChanged,
    this.onFieldSubmitted,
    this.focusNode,
    this.autofillHints = const [AutofillHints.password],
    this.enabled = true,
  });

  @override
  State<PasswordTextFormField> createState() => _PasswordTextFormFieldState();
}

class _PasswordTextFormFieldState extends State<PasswordTextFormField> {
  bool _isObscured = true;

  void _toggleVisibility() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: widget.controller,
      hintText: widget.hintText,
      labelText: widget.labelText,
      validator: widget.validator,
      obscureText: _isObscured,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      focusNode: widget.focusNode,
      autofillHints: widget.autofillHints,
      enabled: widget.enabled,
      suffixIcon: IconButton(
        icon: Icon(
          _isObscured ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
          size: 20,
          color: context.colorScheme.onSurfaceVariant,
        ),
        splashRadius: 20,
        onPressed: _toggleVisibility,
      ),
    );
  }
}

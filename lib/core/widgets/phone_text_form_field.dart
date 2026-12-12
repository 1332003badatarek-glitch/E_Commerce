import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context_extension.dart';
import 'custom_text_form_field.dart';

class PhoneTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final String initialCountryCode;
  final ValueChanged<String>? onCountryChanged;
  final ValueChanged<String>? onFullPhoneChanged;
  final TextInputAction textInputAction;
  final bool enabled;

  const PhoneTextFormField({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText = 'Your number',
    this.labelText,
    this.validator,
    this.initialCountryCode = 'EG',
    this.onCountryChanged,
    this.onFullPhoneChanged,
    this.textInputAction = TextInputAction.done,
    this.enabled = true,
  });

  @override
  State<PhoneTextFormField> createState() => _PhoneTextFormFieldState();
}

class _PhoneTextFormFieldState extends State<PhoneTextFormField> {
  late Country _selectedCountry;
  String _currentPhone = '';

  @override
  void initState() {
    super.initState();
    _selectedCountry =
        CountryParser.tryParseCountryCode(widget.initialCountryCode) ??
        CountryParser.parseCountryCode('EG');
  }

  void _notifyFullPhone() {
    widget.onFullPhoneChanged?.call(
      '+${_selectedCountry.phoneCode}${_currentPhone.trim()}',
    );
  }

  void _pickCountry() {
    if (!widget.enabled) return;

    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() => _selectedCountry = country);
        widget.onCountryChanged?.call('+${country.phoneCode}');
        _notifyFullPhone();
      },
      countryListTheme: CountryListThemeData(
        backgroundColor: context.colorScheme.surface,
        bottomSheetHeight: 500,
        textStyle: AppTextStyles.body14Regular,
        searchTextStyle: AppTextStyles.inputText14Medium,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusLarge),
        ),
        inputDecoration: InputDecoration(
          hintText: 'Search country...',
          prefixIcon: Icon(
            Icons.search,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      hintText: widget.hintText,
      labelText: widget.labelText,
      validator: widget.validator,
      keyboardType: TextInputType.phone,
      textInputAction: widget.textInputAction,
      enabled: widget.enabled,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (value) {
        _currentPhone = value;
        _notifyFullPhone();
      },
      prefixIcon: InkWell(
        onTap: _pickCountry,
        borderRadius: AppDimensions.borderRadiusPill,
        child: Padding(
          padding: const EdgeInsets.only(left: 18, right: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _selectedCountry.flagEmoji,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 16,
                color: context.colorScheme.onSurface,
              ),
              const SizedBox(width: 12),
              Container(
                width: 1,
                height: 24,
                color: context.colorScheme.outline,
              ),
              const SizedBox(width: 10),
            ],
          ),
        ),
      ),
    );
  }
}

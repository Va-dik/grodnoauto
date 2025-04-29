import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final bool isReadOnly;
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;
  final bool isDropdown;
  final List<DropdownMenuItem<String>>? items;
  final bool useDebounce; // New flag for debounce control

  const CustomTextField({
    super.key,
    required this.label,
    this.prefixIcon,
    this.isPassword = false,
    required this.onChanged,
    this.validator,
    this.isReadOnly = false,
    this.onTap,
    this.controller,
    this.inputFormatters,
    this.isDropdown = false,
    this.items,
    this.suffixIcon,
    this.useDebounce = true,
  });

  const CustomTextField.password({
    super.key,
    required this.label,
    required this.onChanged,
    this.validator,
  })  : prefixIcon = const Icon(Iconsax.password_check),
        isPassword = true,
        isReadOnly = false,
        onTap = null,
        controller = null,
        inputFormatters = null,
        isDropdown = false,
        items = null,
        suffixIcon = null,
        useDebounce = false;

  const CustomTextField.date({
    super.key,
    required this.label,
    required this.onTap,
    required this.controller,
    this.onChanged,
  })  : prefixIcon = const Icon(Iconsax.calendar),
        isPassword = false,
        isReadOnly = true,
        inputFormatters = null,
        isDropdown = false,
        items = null,
        validator = null,
        suffixIcon = null,
        useDebounce = false;

  const CustomTextField.phone({
    super.key,
    required this.controller,
    required this.inputFormatters,
    this.onChanged,
  })  : label = 'Телефон',
        prefixIcon = const Icon(Iconsax.call),
        isPassword = false,
        isReadOnly = false,
        onTap = null,
        isDropdown = false,
        items = null,
        validator = null,
        suffixIcon = null,
        useDebounce = false;

  const CustomTextField.dropdown({
    super.key,
    required this.label,
    required this.prefixIcon,
    required this.items,
    required this.onChanged,
  })  : isPassword = false,
        isReadOnly = false,
        onTap = null,
        controller = null,
        inputFormatters = null,
        isDropdown = true,
        validator = null,
        suffixIcon = null,
        useDebounce = false;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isTextInvisible = true;

  @override
  Widget build(BuildContext context) {
    if (widget.isDropdown && widget.items != null) {
      return DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: widget.label,
          prefixIcon: widget.prefixIcon,
        ),
        onChanged: widget.onChanged,
        items: widget.items,
      );
    }

    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword ? isTextInvisible : false,
      readOnly: widget.isReadOnly,
      style: Theme.of(context).textTheme.titleLarge,
      onTap: widget.onTap,
      inputFormatters: widget.inputFormatters,
      onChanged: (value) {
        if (value.isNotEmpty) {
          if (widget.onChanged != null) {
            widget.onChanged!(value);
          }
        }
      },
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        labelText: widget.label,
        labelStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w400,
              color: const Color(0xFF989AAB),
            ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(isTextInvisible ? Iconsax.eye_slash : Iconsax.eye),
                onPressed: () =>
                    setState(() => isTextInvisible = !isTextInvisible),
              )
            : widget.suffixIcon,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextInput extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? errorMessage;
  final String? initialValue;
  final AutovalidateMode? autoValidateMode;
  final FocusNode? focusNode;
  final bool readOnly;
  final bool obscureText;
  final bool labelLarge;
  final void Function()? onTap;
  final String? Function(String? value)? validator;
  final ValueChanged<String>? onValueChanged;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final Color? cursorColor;

  const TextInput({
    super.key,
    this.controller,
    this.onValueChanged,
    this.readOnly = false,
    this.autoValidateMode,
    this.onTap,
    this.validator,
    this.errorMessage,
    this.initialValue,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.labelLarge = false,
    this.focusNode,
    this.labelText,
    this.hintText,
    this.inputFormatters,
    this.maxLines = 1,
    this.cursorColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label: labelText, labelLarge: labelLarge),

        SizedBox(height: MediaQuery.of(context).size.height * 0.01),

        TextFormField(
          cursorColor: cursorColor,
          focusNode: focusNode,
          maxLines: maxLines,
          autovalidateMode: autoValidateMode,
          initialValue: initialValue,
          onTap: onTap,
          readOnly: readOnly,
          controller: controller,
          onChanged: onValueChanged,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            errorText: errorMessage,
          ),
          obscureText: obscureText,
          validator: validator,
          inputFormatters: inputFormatters,
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  final String? label;
  final bool labelLarge;

  const _Label({required this.label, required this.labelLarge});

  @override
  Widget build(BuildContext context) {
    final appTypography = Theme.of(context).textTheme;

    return Visibility(
      visible: label != null,
      child: Text(
        label ?? '',
        style: labelLarge ? appTypography.labelLarge : appTypography.bodyLarge,
      ),
    );
  }
}

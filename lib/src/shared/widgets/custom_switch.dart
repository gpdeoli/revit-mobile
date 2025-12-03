import 'package:flutter/material.dart';

class CustomSwitch extends StatelessWidget {
  const CustomSwitch({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.activeThumbColor,
    this.activeTrackColor,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeThumbColor;
  final Color? activeTrackColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: activeThumbColor,
          activeTrackColor: activeTrackColor,
        ),
      ],
    );
  }
}

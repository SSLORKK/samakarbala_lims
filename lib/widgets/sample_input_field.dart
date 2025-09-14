import 'package:flutter/material.dart';

/// Reusable compact numeric input used for wells/counts.
class SampleInputField extends StatelessWidget {
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final String? label;
  final double width;
  const SampleInputField({super.key, this.initialValue, this.onChanged, this.label, this.width = 96});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        ),
        controller: TextEditingController(text: initialValue ?? '')
          ..selection = TextSelection.fromPosition(TextPosition(offset: (initialValue ?? '').length)),
        onChanged: onChanged,
      ),
    );
  }
}

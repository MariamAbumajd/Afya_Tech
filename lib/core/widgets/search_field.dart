import 'package:flutter/material.dart';
import 'app_text_field.dart';

/// Common search input field.
class SearchField extends StatelessWidget {
  final String hint;
  final void Function(String)? onChanged;

  const SearchField({
    super.key,
    required this.hint,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      hint: hint,
      prefixIcon: const Icon(Icons.search),
      onChanged: onChanged,
    );
  }
}

import 'package:flutter/material.dart';

class TransactionTextFieldWidget extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final void Function(String?) onSaved;
  final TextInputType keyboardType;

  const TransactionTextFieldWidget({
    super.key,
    required this.labelText,
    this.hintText,
    required this.controller,
    required this.validator,
    required this.onSaved,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onSaved: onSaved,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

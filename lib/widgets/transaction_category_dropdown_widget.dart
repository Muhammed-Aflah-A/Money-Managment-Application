import 'package:flutter/material.dart';

class TransactionCategoryDropdownWidget extends StatelessWidget {
  final List<String> categories;
  final String? selectedCategory;
  final String? Function(String?) validator;
  final void Function(String?) onChanged;

  const TransactionCategoryDropdownWidget({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.validator,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: selectedCategory,
      validator: validator,
      decoration: const InputDecoration(
        labelText: 'Category',
        border: OutlineInputBorder(),
      ),
      items: categories.map((category) {
        return DropdownMenuItem<String>(value: category, child: Text(category));
      }).toList(),
      onChanged: onChanged,
    );
  }
}

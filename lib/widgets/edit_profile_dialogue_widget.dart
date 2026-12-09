import 'package:flutter/material.dart';

class EditProfileDialogueWidget extends StatelessWidget {
  final String title;
  final String labelText;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final void Function(String?) onSaved;
  final GlobalKey<FormState> formKey;
  final VoidCallback onSave;
  final bool isSaving;
  final VoidCallback onCancel;

  const EditProfileDialogueWidget({
    super.key,
    required this.title,
    required this.labelText,
    required this.controller,
    required this.validator,
    required this.onSaved,
    required this.formKey,
    required this.onSave,
    required this.isSaving,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title, textAlign: TextAlign.center),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          validator: validator,
          onSaved: onSaved,
          autofocus: true,
          decoration: InputDecoration(
            labelText: labelText,
            border: const OutlineInputBorder(),
          ),
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: isSaving ? null : onCancel,
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: isSaving ? null : onSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          child: isSaving
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Save'),
        ),
      ],
    );
  }
}

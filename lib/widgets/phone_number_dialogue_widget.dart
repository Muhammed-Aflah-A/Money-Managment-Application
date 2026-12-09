import 'package:flutter/material.dart';

class PhoneNumberDialogueWidget extends StatelessWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String? Function(String?) validator;
  final void Function(String?) onSaved;
  final VoidCallback onSendOtp;
  final bool isSendingOtp;
  final VoidCallback onCancel;
  const PhoneNumberDialogueWidget({
    super.key,
    required this.controller,
    required this.formKey,
    required this.validator,
    required this.onSaved,
    required this.onSendOtp,
    required this.isSendingOtp,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Mobile Number', textAlign: TextAlign.center),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          keyboardType: TextInputType.phone,
          validator: validator,
          onSaved: onSaved,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Mobile Number',
            hintText: '+919876543210',
            border: OutlineInputBorder(),
          ),
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: isSendingOtp ? null : onCancel,
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: isSendingOtp ? null : onSendOtp,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          child: isSendingOtp
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Send OTP'),
        ),
      ],
    );
  }
}

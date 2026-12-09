import 'package:flutter/material.dart';

class OtpVerificationDialogueWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onVerify;
  final bool isVerifying;
  final VoidCallback onCancel;

  const OtpVerificationDialogueWidget({
    super.key,
    required this.controller,
    required this.onVerify,
    required this.isVerifying,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Verify Mobile Number', textAlign: TextAlign.center),
      content: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        maxLength: 6,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: 'OTP',
          hintText: 'Enter 6-digit OTP',
          border: OutlineInputBorder(),
          counterText: '',
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: isVerifying ? null : onCancel,
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: isVerifying ? null : onVerify,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          child: isVerifying
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Verify'),
        ),
      ],
    );
  }
}

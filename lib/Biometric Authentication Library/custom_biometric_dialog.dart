import 'package:flutter/material.dart';

class CustomBiometricDialog extends StatelessWidget {
  final VoidCallback onAuthenticate;
  final VoidCallback onPin;

  const CustomBiometricDialog({
    super.key,
    required this.onAuthenticate,
    required this.onPin,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text("Secure Login"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.fingerprint, size: 64),
          SizedBox(height: 12),
          Text(
            "Use Face ID or Fingerprint to continue",
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: onPin,
          child: const Text("Use PIN"),
        ),
        ElevatedButton(
          onPressed: onAuthenticate,
          child: const Text("Continue"),
        ),
      ],
    );
  }
}

import 'package:biometric_auth_library/Biometric%20Authentication%20Library/biometric_custom_dialog.dart';
import 'package:biometric_auth_library/Biometric%20Authentication%20Library/biometric_service.dart';
import 'package:biometric_auth_library/Biometric%20Authentication%20Library/fallback_pin_ui.dart';
import 'package:flutter/material.dart';



class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _startBiometric(BuildContext context) async {
    final auth = BiometricAuthService();
    final success = await auth.authenticate();

    if (success) {
      _goHome(context);
    } else {
      final pinOk = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PinFallbackScreen()),
      );

      if (pinOk == true) _goHome(context);
    }
  }

  void _goHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void _showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => CustomBiometricDialog(
        onAuthenticate: () {
          Navigator.pop(context);
          _startBiometric(context);
        },
        onPin: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PinFallbackScreen()),
          ).then((ok) {
            if (ok == true) _goHome(context);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showCustomDialog(context),
          child: const Text("Login Securely"),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Authenticated 🎉",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

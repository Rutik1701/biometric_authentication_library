import 'package:flutter/material.dart';
import 'package:biometric_auth_library/Biometric%20Authentication%20Library/biometric_auth_service.dart';
import 'package:biometric_auth_library/Biometric%20Authentication%20Library/custom_biometric_dialog.dart';
import 'package:biometric_auth_library/Biometric%20Authentication%20Library/pin_fall_back_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isAuthenticating = false;

  Future<void> _startBiometric(BuildContext context) async {
    if (_isAuthenticating) return;

    setState(() => _isAuthenticating = true);

    final auth = BiometricAuthService();
    final success = await auth.authenticate();

    setState(() => _isAuthenticating = false);

    if (!mounted) return;

    if (success) {
      _goHome(context);
    } else {
      final pinOk = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PinFallbackScreen()),
      );

      if (pinOk == true && mounted) _goHome(context);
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
            if (ok == true && mounted) _goHome(context);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isAuthenticating
            ? Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text("Authenticating..."),
          ],
        )
            : ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () => _showCustomDialog(context),
          child: const Text(
            "Login Securely",
            style: TextStyle(fontSize: 16),
          ),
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
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
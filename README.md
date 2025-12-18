# 🔐 Biometric Authentication Library (Flutter)

A Flutter-based Biometric Authentication Library supporting:

✅ Face Unlock

✅ Fingerprint Authentication

✅ Fallback PIN UI

✅ Custom Biometric Dialog (Pre-auth UI)

---

## ✨ Features

🔓 Face Unlock (if supported by device)

👆 Fingerprint Authentication

🔁 Automatic biometric selection (handled by OS)

🔢 Custom PIN fallback screen

🎨 Custom biometric dialog UI

📱 Android & iOS support

🔐 System-level security (BiometricPrompt / FaceID)
---

## ✨ Preview



https://github.com/user-attachments/assets/0b0c5736-7a10-4407-be20-eb3a5b0db123


---
##🧠 How It Works

```
Custom Biometric Dialog (Flutter UI)
              ↓
System Biometric Prompt (Face / Fingerprint)
              ↓
✔ Success → App Home
❌ Failure → Custom PIN Screen

```
## ✨ Installation
Add this to your package's pubspec.yaml file:
```
dependencies:
  biometric_auth_library: ^1.0.0
```
📦 Dependencies
```
dependencies:
  flutter:
    sdk: flutter
  local_auth: ^2.2.0
```
🧩 From local path (for development)
```
dependencies:
  biometric_auth_library:
    path: ../biometric_auth_library
```
from git:
```
dependencies:
  biometric_auth_library:
    git:
      url: https://github.com/yourusername/biometric_auth_library.git
      ref: main

```
Then Run:
```
flutter pub get
```
##🤖 Android Setup (Required)
---
AndroidManifest.xml
```
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
<uses-permission android:name="android.permission.USE_FINGERPRINT"/>

```
##build.gradle.kts
---
```
android {
    compileSdk = 34
    ndkVersion = "27.0.12077973"

    defaultConfig {
        minSdk = 23
        targetSdk = 34
    }
}

```
##MainActivity.kt
---
```
package com.example.biometric_auth_library

import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity : FlutterFragmentActivity()

```
## 📁 Folder Structure
```
biometric_auth_library/
│
├── android/
│   └── app/
│       └── src/
│           └── main/
│               ├── AndroidManifest.xml
│               └── kotlin/
│                   └── com/
│                       └── example/
│                           └── biometric_auth_library/
│                               └── MainActivity.kt
│
├── ios/
│   └── Runner/
│       └── Info.plist
│
├── lib/
│   ├── biometric_auth_library.dart     # Library export file
│   │
│   ├── src/
│   │   ├── biometric_auth_service.dart # Face + Fingerprint logic
│   │   ├── custom_biometric_dialog.dart# Custom biometric UI
│   │   ├── pin_fallback_screen.dart    # PIN fallback UI
│   │   └── login_screen.dart            # Example login flow
│   │
│   └── example/
│       └── main.dart                    # Example app usage
│
├── test/
│   └── biometric_auth_library_test.dart
│
├── pubspec.yaml
├── README.md
├── CHANGELOG.md
├── LICENSE
└── analysis_options.yaml

  ```
## 🔐 Biometric Authentication Service 🚀 Usage 
```
import 'package:local_auth/local_auth.dart';

class BiometricAuthService {
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> authenticate() async {
    try {
      final canCheck =
          await _auth.canCheckBiometrics || await _auth.isDeviceSupported();

      if (!canCheck) return false;

      return await _auth.authenticate(
        localizedReason: 'Authenticate using biometrics',
        options: const AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}

```
## 🎨 Custom Biometric Dialog 🚀 Usage 
```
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
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top icon container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.fingerprint,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 20),

            // Title
            const Text(
              "Secure Login",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              "Authenticate using Face ID or Fingerprint",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 28),

            // Primary button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: onAuthenticate,
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // PIN fallback
            TextButton(
              onPressed: onPin,
              child: const Text(
                "Use PIN instead",
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}





```
## 🔢 PIN Fallback Screen 🚀 Usage 
```
import 'package:flutter/material.dart';

class PinFallbackScreen extends StatefulWidget {
  const PinFallbackScreen({super.key});

  @override
  State<PinFallbackScreen> createState() => _PinFallbackScreenState();
}

class _PinFallbackScreenState extends State<PinFallbackScreen> {
  final TextEditingController _controller = TextEditingController();
  final String correctPin = "1234";

  bool _isError = false;

  void _verifyPin() {
    if (_controller.text == correctPin) {
      Navigator.pop(context, true);
    } else {
      setState(() => _isError = true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Incorrect PIN"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PIN Verification"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Lock icon
            Icon(
              Icons.lock_outline,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),

            const SizedBox(height: 16),

            const Text(
              "Enter your PIN",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Use your 4-digit PIN to continue",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 32),

            // PIN field
            TextField(
              controller: _controller,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                letterSpacing: 12,
              ),
              decoration: InputDecoration(
                counterText: "",
                hintText: "• • • •",
                errorText: _isError ? "Incorrect PIN" : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              onChanged: (_) {
                if (_isError) setState(() => _isError = false);
              },
            ),

            const SizedBox(height: 20),

            // Verify button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _verifyPin,
                child: const Text(
                  "Verify PIN",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


```
## 🔑 Login Screen (Complete Flow) 🚀 Usage 
```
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




```

## 📜 License
MIT License
```
Copyright (c) 2025 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```

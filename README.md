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
  final controller = TextEditingController();
  final String correctPin = "1234";

  void _verifyPin() {
    if (controller.text == correctPin) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wrong PIN")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enter PIN")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: controller,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: const InputDecoration(labelText: "4-digit PIN"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _verifyPin,
              child: const Text("Verify"),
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

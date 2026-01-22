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
        padding: const EdgeInsets.symmetric(vertical: 28,horizontal: 28),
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
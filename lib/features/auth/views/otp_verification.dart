import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class OtpVerificationScreen extends StatelessWidget {
  final otpCtrl = TextEditingController();
  final AuthController controller = Get.find<AuthController>();

  OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final phone = args['phone'];

    return Scaffold(
      appBar: AppBar(title: Text("Verify $phone")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: otpCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "OTP Code"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => controller.verifyOTP(otpCtrl.text),
              child: const Text("Verify"),
            ),
          ],
        ),
      ),
    );
  }
}

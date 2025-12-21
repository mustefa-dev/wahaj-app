import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

// This screen is deprecated - OTP verification is no longer used
// Registration is now direct, and password reset uses email links
class VerifyOTPCode extends StatelessWidget {
  const VerifyOTPCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("verifyMobileNumber".tr),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline,
                size: 64,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 24),
              Text(
                "featureNotAvailable".tr,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                "otpNotRequired".tr,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                title: "back".tr,
                onTapFun: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

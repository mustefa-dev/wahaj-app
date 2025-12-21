import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/SubscriptionsController.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/Models/enum.dart';

class PaymentStatus extends StatefulWidget {
  final String code;
  const PaymentStatus({super.key, required this.code});

  @override
  State<PaymentStatus> createState() => _PaymentStatusState();
}

class _PaymentStatusState extends State<PaymentStatus> {
  final SubscriptionsController subscriptionsController = Get.find();
  PaymentProcessStatus status = PaymentProcessStatus.inProgress;
  String? message;

  requestSubscription() async {
    await subscriptionsController.subscribe(widget.code).then((value) {
      setState(() {
        status = PaymentProcessStatus.success;
      });
    }).catchError((e) {
      setState(() {
        status = PaymentProcessStatus.fail;
        message = e.toString();
      });
    }).whenComplete(() {});
  }

  @override
  void initState() {
    requestSubscription();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(),

              // Status Content
              _buildStatusContent(),

              // Action Buttons
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusContent() {
    switch (status) {
      case PaymentProcessStatus.inProgress:
        return Column(
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "verifying".tr,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "verifyingDesc".tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ],
        );

      case PaymentProcessStatus.success:
        return Column(
          children: [
            // Success Icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withOpacity(0.1),
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 60,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "premiumActivated".tr,
              style: Theme.of(context).textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "successDesc".tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Success Illustration
            SvgPicture.asset(
              "assets/svg/payment_success.svg",
              width: 180,
            ),
          ],
        );

      case PaymentProcessStatus.fail:
        return Column(
          children: [
            // Failure Icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.error.withOpacity(0.1),
              ),
              child: Icon(
                Icons.close,
                color: Theme.of(context).colorScheme.error,
                size: 50,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "paymentFailed".tr,
              style: Theme.of(context).textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                message ?? "paymentFailedDesc".tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildActionButtons() {
    if (status == PaymentProcessStatus.inProgress) {
      return const SizedBox();
    }

    return Column(
      children: [
        if (status == PaymentProcessStatus.fail) ...[
          PrimaryButton(
            title: 'backToPayment',
            onTapFun: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            title: 'backToHome',
            onTapFun: () async {
              Navigator.of(context).pushNamedAndRemoveUntil("/layout", (r) => false);
            },
          ),
        ] else ...[
          PrimaryButton(
            title: 'backToHome',
            onTapFun: () async {
              final StudentsController studentController = Get.find();
              await studentController.fullDetails(true).then((value) {
                Navigator.of(context).pushNamedAndRemoveUntil("/layout", (r) => false);
              });
            },
          ),
        ],
      ],
    );
  }
}

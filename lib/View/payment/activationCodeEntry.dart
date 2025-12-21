import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SubscriptionsController.dart';
import 'package:wahaj/Services/permission.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/payment/status.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';

class ActivationCodeEntry extends StatefulWidget {
  final String bundleId;
  final String bundleTitle;
  final String price;
  final String? code;
  final VoidCallback? onSuccess;

  const ActivationCodeEntry({
    super.key,
    required this.bundleId,
    required this.bundleTitle,
    required this.price,
    this.code,
    this.onSuccess,
  });

  @override
  State<ActivationCodeEntry> createState() => _ActivationCodeEntryState();
}

class _ActivationCodeEntryState extends State<ActivationCodeEntry> {
  TextEditingController controller = TextEditingController();
  final SubscriptionsController subscriptionsController = Get.find();
  String? message;
  bool loading = false;

  @override
  void initState() {
    if (widget.code != null) {
      controller = TextEditingController(text: widget.code);
    }
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: SettingProfileAppBar(title: 'activationCode'.tr),
      ),
      body: Container(
        height: size.height,
        width: size.width,
        padding: pageContentPadding,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.2, 0.4, 0.7, 0.9],
            colors: Theme.of(context).brightness == Brightness.light
                ? [
                    const Color(0xFF92CECD).withOpacity(0.2),
                    const Color(0xFF92CECD).withOpacity(0.5),
                    const Color(0xFFFFD396).withOpacity(0.5),
                    const Color(0xFFFFD396).withOpacity(0.2),
                  ]
                : [
                    const Color.fromRGBO(146, 206, 205, 0.14),
                    const Color.fromRGBO(146, 206, 205, 0.18),
                    const Color.fromRGBO(255, 211, 150, 0.18),
                    const Color.fromRGBO(255, 211, 150, 0.14)
                  ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Icon with background
                Container(
                  padding: const EdgeInsets.all(35.0),
                  margin: const EdgeInsets.only(bottom: 25.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).primaryColor.withOpacity(0.07),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Theme.of(context).primaryColor,
                    ),
                    child: SvgPicture.asset(
                      'assets/svg/key2.svg',
                      width: 40,
                      height: 40,
                      color: Colors.white,
                    ),
                  ),
                ),

                // Title
                Text(
                  "enterActivationKey".tr,
                  style: Theme.of(context).textTheme.displayMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "activationKeyDesc".tr,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),

                // Code Input Field
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(40),
                    color: Theme.of(context).cardColor,
                  ),
                  child: TextField(
                    controller: controller,
                    textAlign: TextAlign.center,
                    textCapitalization: TextCapitalization.characters,
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      letterSpacing: 2,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "---- ---- ---- ----",
                      hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                        color: Colors.grey.shade400,
                      ),
                      alignLabelWithHint: true,
                    ),
                    onChanged: (value) {
                      setState(() {
                        message = null;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 32),

                // QR Code Scan Card
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        "assets/svg/QR_code.svg",
                        width: 60,
                        height: 60,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "qrHintScan".tr,
                        style: Theme.of(context).textTheme.displaySmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      SecondaryButton(
                        title: "qrHintScanHint",
                        onTapFun: () async {
                          setState(() {
                            message = null;
                          });

                          await requestCameraPermissions().then((value) async {
                            final result = await Navigator.of(context).pushNamed("/QRCodeScanning");
                            if (result != null) {
                              setState(() {
                                controller.text = result.toString().toUpperCase();
                              });
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Error Message
                if (message != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: Colors.red, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            message!,
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Complete Payment Button
                loading
                    ? const Center(child: CircularProgressIndicator.adaptive())
                    : PrimaryButton(
                        title: "completePaymentProcess",
                        onTapFun: () async {
                          if (controller.text.trim().isEmpty) {
                            setState(() {
                              message = "enterActivationCode".tr;
                            });
                            return;
                          }

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (builder) => PaymentStatus(
                                code: controller.text.trim(),
                              ),
                            ),
                          ).then((value) {
                            // If payment was successful, call the callback
                            if (widget.onSuccess != null) {
                              widget.onSuccess!();
                            }
                          });
                        },
                      ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

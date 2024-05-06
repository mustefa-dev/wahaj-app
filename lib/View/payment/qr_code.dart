import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/payment/status.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/Models/enum.dart';

class QRCodeMethod extends StatefulWidget {
  const QRCodeMethod({super.key});

  @override
  State<QRCodeMethod> createState() => _QRCodeMethodState();
}

class _QRCodeMethodState extends State<QRCodeMethod> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        padding: pageContentPadding,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [
              0.2,
              0.4,
              0.7,
              0.9,
            ],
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(35.0),
                    margin: const EdgeInsets.only(bottom: 25.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                        color: Theme.of(context).primaryColor.withOpacity(0.07)
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Theme.of(context).primaryColor),
                      child: SvgPicture.asset(
                        'assets/svg/logo.svg',
                        width: 40,
                        height: 40,
                      ),
                    ),
                  ),
                  Text(
                    "enterKey".tr,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(40)),
                    child: TextField(
                      controller: controller,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "---- ----",
                          hintStyle: Theme.of(context).textTheme.displayMedium,
                          alignLabelWithHint: true),
                    ),
                  ),
                  Text(
                    "enterKeyDesc".tr,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),

              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16)
                ),
                child: Column(
                  children: [
                    SvgPicture.asset("assets/svg/QR_code.svg"),
                    const SizedBox(height: 8,),
                    Text("qrHintScan".tr, style: Theme.of(context).textTheme.displaySmall,),
                    const SizedBox(height: 30,),
                    SecondaryButton(title: "qrHintScanHint", onTapFun: () {})
                  ],
                ),
              ),

              PrimaryButton(title: "completePayment", onTapFun: () {
               Navigator.push(context, MaterialPageRoute(builder: (builder) => const PaymentStatus(status: PaymentProcessStatus.inProgress)));
              })
            ],
          ),
        ),
      ),
    );
  }
}

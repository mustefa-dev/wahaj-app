import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/View/widget/custom/logoBox.dart';
import 'package:wahaj/View/widget/custom/logoRoundedBox.dart';

class LoginRegisterScreen extends StatelessWidget {
  static const String id = "/LoginRegisterScreen";
  const LoginRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 450,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    left: 0,
                    child: Container(
                      height: 420,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [
                              Theme.of(context).primaryColor,
                              Theme.of(context).brightness == Brightness.light
                                  ? Theme.of(context).primaryColorLight
                                  : Theme.of(context).primaryColorDark,
                            ],
                          ),
                          borderRadius: const BorderRadius.vertical(
                              bottom: Radius.elliptical(210, 90))),
                      child: Stack(
                        children: [
                          const Positioned(
                              top: 60,
                              right: 0,
                              left: 0,
                              child:
                              Opacity(opacity: 0.2, child: LogoSizedBox())),
                          Positioned(
                              top: 0,
                              right: 0,
                              left: 0,
                              child: SvgPicture.asset("assets/svg/intro.svg")),
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 350,
                    right: 0,
                    left: 0,
                    child: RoundedLogoBox(),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 32,
            ),
            Padding(
              padding: primaryPadding,
              child: Column(
                children: [
                  Text(
                    "discoverCreateExcellence".tr,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SizedBox(
                    width: 235,
                    child: Text(
                      "wahajDescription".tr,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  PrimaryButton(
                    title: "login".tr,
                    onTapFun: () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed("/login");
                    },
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SecondaryButton(
                    title: "signup".tr,
                    onTapFun: () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed("/signup");
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

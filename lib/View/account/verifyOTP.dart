import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/models/enum.dart';

class VerifyOTPCode extends StatefulWidget {
  const VerifyOTPCode({super.key});

  @override
  State<VerifyOTPCode> createState() => _VerifyOTPCodeState();
}

class _VerifyOTPCodeState extends State<VerifyOTPCode> {
  final AuthorizationController authorizationController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey();
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    final arguments = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    final OTPVerificationStatus status = arguments['status'];
    return AccountContainer(
      title: "verifyMobileNumber".tr,
      description: status == OTPVerificationStatus.signup
          ? "verifyMobileNumberSignupDescription".tr
          : "verifyMobileNumberForgetPasswordDescription".tr,
      iconPath: "assets/svg/verify.svg",
      body: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Align(
                alignment: Alignment.center,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: PinCodeTextField(
                    controller: authorizationController.otp,
                    autofocus: false,
                    isCupertino: false,
                    maxLength: 6,
                    pinBoxRadius: 20,
                    pinBoxBorderWidth: 1,
                    pinBoxColor: Colors.transparent,
                    highlightColor: Theme.of(context).primaryColor,
                    defaultBorderColor: Theme.of(context).colorScheme.outline,
                    hasTextBorderColor: Theme.of(context).colorScheme.outline,
                    errorBorderColor: Theme.of(context).colorScheme.error,
                    highlightAnimationBeginColor:
                        Theme.of(context).primaryColor,
                    highlightAnimationEndColor:
                        Theme.of(context).secondaryHeaderColor,
                    pinTextStyle: Theme.of(context).textTheme.displayMedium,
                    onTextChanged: (text) {
                      // TODO: Implement on text change function
                    },
                    wrapAlignment: WrapAlignment.center,
                    pinBoxDecoration:
                        ProvidedPinBoxDecoration.defaultPinBoxDecoration,
                    highlightAnimation: true,
                    pinTextAnimatedSwitcherTransition:
                        ProvidedPinBoxTextAnimation.scalingTransition,
                    pinTextAnimatedSwitcherDuration:
                        const Duration(milliseconds: 300),
                  ),
                ),
              ),
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                      text: "otpCodeHadSend".tr,
                      style: Theme.of(context).textTheme.bodySmall),
                  TextSpan(
                      text: authorizationController.mobile,
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "resendOtpCode".tr,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
      bottomWidget: Column(
        children: [
          if (message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                message!.tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          loading
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : PrimaryButton(
                  title: "verifyOtpCode".tr,
                  onTapFun: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        loading = true;
                        message = null;
                      });
                      if (status == OTPVerificationStatus.resetPassword) {
                        await authorizationController
                            .passwordResetPre()
                            .then((value) {
                          Navigator.of(context, rootNavigator: true)
                              .pushNamed("/setupNewPassword");
                        }).catchError((error) {
                          setState(() {
                            message = error;
                          });
                        }).whenComplete(() {
                          setState(() {
                            loading = false;
                          });
                        });
                      } else if (status == OTPVerificationStatus.signup) {
                        await authorizationController
                            .pre_register()
                            .then((value) {
                          Navigator.of(context, rootNavigator: true)
                              .pushNamed("/signupStepper");
                        }).catchError((error) {
                          setState(() {
                            message = error;
                          });
                        }).whenComplete(() {
                          setState(() {
                            loading = false;
                          });
                        });
                      }
                    }
                  }),
          const SizedBox(
            height: 16,
          ),
          if (status == OTPVerificationStatus.update)
            SecondaryButton(
                title: "backToSignUp".tr,
                onTapFun: () {
                  Navigator.pop(context);
                }),
        ],
      ),
    );
  }
}

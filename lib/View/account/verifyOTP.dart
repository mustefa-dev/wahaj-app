import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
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
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController code = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final arguments = (ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{}) as Map;
    final OTPVerificationStatus status = arguments['status'];
    return AccountContainer(
      title: "verifyMobileNumber".tr, description: status == OTPVerificationStatus.signup ? "verifyMobileNumberSignupDescription".tr : "verifyMobileNumberForgetPasswordDescription".tr,
        iconPath: "assets/svg/verify.svg",
        body:  Form(
      key: formKey,
      child: Column(crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Align(
              alignment: Alignment.center,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: PinCodeTextField(
                  controller: code,
                  autofocus: false,
                  isCupertino: false,
                  maxLength: 4,
                  pinBoxRadius: 20,
                  pinBoxBorderWidth: 1,
                  pinBoxColor: Colors.transparent,
                  highlightColor: Theme.of(context).primaryColor,
                  defaultBorderColor: Theme.of(context).colorScheme.outline,
                  hasTextBorderColor: Theme.of(context).colorScheme.outline,
                  errorBorderColor: Theme.of(context).colorScheme.error,
                  highlightAnimationBeginColor: Theme.of(context).primaryColor,
                  highlightAnimationEndColor: Theme.of(context).secondaryHeaderColor,
                  pinTextStyle: Theme.of(context).textTheme.displayMedium,
                  onTextChanged: (text) {
                    // TODO: Implement on text change function
                  },
                  wrapAlignment: WrapAlignment.center,
                  pinBoxDecoration: ProvidedPinBoxDecoration.defaultPinBoxDecoration,
                  highlightAnimation: true,
                  pinTextAnimatedSwitcherTransition:
                  ProvidedPinBoxTextAnimation.scalingTransition,
                  pinTextAnimatedSwitcherDuration: const Duration(milliseconds: 300),

                ),
              ),
            ),
          ),
          Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
              children: [
                TextSpan(text: "otpCodeHadSend".tr, style: Theme.of(context).textTheme.bodySmall),
                TextSpan(text: "0771234567", style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 5,),
          Text("resendOtpCode".tr, style: Theme.of(context).textTheme.bodyLarge,),
        ],
      ),
    ),
    bottomWidget: Column(
      children: [
        PrimaryButton(title: "verifyOtpCode".tr, onTapFun: (){
          if(status == OTPVerificationStatus.resetPassword) {
            Navigator.of(context, rootNavigator: true)
                    .pushNamed("/setupNewPassword");
          } else if (status == OTPVerificationStatus.signup) {
            Navigator.of(context, rootNavigator: true)
                    .pushNamed("/signupStepper");
          }
        }),
        const SizedBox(height: 16,),
        SecondaryButton(title: "backToSignUp".tr, onTapFun: (){
          Navigator.pop(context);
        }),
      ],
    ),);
  }
}

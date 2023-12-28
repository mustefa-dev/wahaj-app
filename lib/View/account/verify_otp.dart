import 'package:flutter/material.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:wahaj/View/account/widget/account_container.dart';
import 'package:wahaj/View/widget/button/primary_button.dart';
import 'package:wahaj/View/widget/button/secondary_button.dart';
import 'package:wahaj/l10n/app_localizations.dart';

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
    return AccountContainer(
      title:AppLocalizations.of(context)!.verifyMobileNumber, description: AppLocalizations.of(context)!.verifyMobileNumberDescription,
        iconPath: "assets/images/verify.png",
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
                TextSpan(text: AppLocalizations.of(context)!.otpCodeHadSend, style: Theme.of(context).textTheme.bodySmall),
                TextSpan(text: "0771234567", style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 5,),
          Text(AppLocalizations.of(context)!.resendOtpCode, style: Theme.of(context).textTheme.bodyLarge,),
          const SizedBox(height: 80,),
          PrimaryButton(title: AppLocalizations.of(context)!.verifyOtpCode, onTapFun: (){ }),
          const SizedBox(height: 16,),
          SecondaryButton(title: AppLocalizations.of(context)!.backToSignUp, onTapFun: (){
            Navigator.pop(context);
          }),
        ],
      ),
    ));
  }
}

import 'package:flutter/material.dart';
import 'package:wahaj/View/account/loginScreen.dart';
import 'package:wahaj/View/account/verifyOTP.dart';
import 'package:wahaj/View/account/widget/alreadyHaveAccount.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/enum.dart';

class RequestResetPassword extends StatefulWidget {
  const RequestResetPassword({super.key});

  @override
  State<RequestResetPassword> createState() => _RequestResetPasswordState();
}

class _RequestResetPasswordState extends State<RequestResetPassword> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light ? Theme.of(context).primaryColorLight : Theme.of(context).primaryColorDark,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/images/forget_password_bg.png"), fit: BoxFit.contain,
              alignment: Alignment.topCenter)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 623,
              padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppLocalizations.of(context)!.forgetYourPassword, style: Theme.of(context).textTheme.displayLarge,),
                        const SizedBox(height: 8,),
                        Text(AppLocalizations.of(context)!.weWillSendYouOTP, style: Theme.of(context).textTheme.bodyMedium,),
                        const SizedBox(height: 53,),
                        CustomMobileNumberField(controller: TextEditingController())
                      ],
                    ),

                    Column(
                      children: [
                        PrimaryButton(title: AppLocalizations.of(context)!.send, onTapFun: () {
                          if(formKey.currentState!.validate()) {
                            Navigator.push(context, MaterialPageRoute(builder: (builder) => const VerifyOTPCode(
                              status: OTPVerificationStatus.resetPassword,
                            )));
                          }
                        }),
                        AlreadyHaveAnAccountCheck(
                          status: AccountBackRoute.forgetPassword,
                            press: () {
                          Navigator.push(context, MaterialPageRoute(builder: (builder) => const LoginScreen()));
                        })
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}


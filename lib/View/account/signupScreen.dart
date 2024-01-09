import 'package:flutter/material.dart';
import 'package:wahaj/View/account/verifyOTP.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/checkboxField.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/enum.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();
  bool approve = false;

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
        title: AppLocalizations.of(context)!.createAccount,
        description: AppLocalizations.of(context)!.signupDescription,
        body: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomMobileNumberField(controller: mobile),
              CustomPasswordField(
                  controller: password,
                  hint: AppLocalizations.of(context)!.passwordHint
              ),
              const SizedBox(height: 80,),
              PrimaryButton(title: AppLocalizations.of(context)!.signup, onTapFun: (){
                // Just to check validation message
                if(formKey.currentState!.validate()) {
                  if(approve) {
                    Navigator.push(context, MaterialPageRoute(builder: (builder) => const VerifyOTPCode(status: OTPVerificationStatus.signup,)));
                  }
                }
              }),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomCheckboxField(
                    check: approve,
                    onChanged: (value) {
                      setState(() {
                        approve = value ?? false;
                      });
                    }
                  ),
                  Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(text: AppLocalizations.of(context)!.approveOn, style: Theme.of(context).textTheme.labelMedium),
                        TextSpan(text: AppLocalizations.of(context)!.serviceAndPrivacy, style: Theme.of(context).textTheme.headlineSmall),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      bottomWidget: Column(
        children: [
          PrimaryButton(title: AppLocalizations.of(context)!.signup, onTapFun: (){
            // Just to check validation message
            if(formKey.currentState!.validate()) {
              if(approve) {
                Navigator.push(context, MaterialPageRoute(builder: (builder) => const VerifyOTPCode(status: OTPVerificationStatus.signup,)));
              }
            }
          }),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomCheckboxField(
                  check: approve,
                  onChanged: (value) {
                    setState(() {
                      approve = value ?? false;
                    });
                  }
              ),
              Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  children: [
                    TextSpan(text: AppLocalizations.of(context)!.approveOn, style: Theme.of(context).textTheme.labelMedium),
                    TextSpan(text: AppLocalizations.of(context)!.serviceAndPrivacy, style: Theme.of(context).textTheme.headlineSmall),
                  ],
                ),
              ),
            ],
          )
        ],
      ),

    );
  }
}

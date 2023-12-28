import 'package:flutter/material.dart';
import 'package:wahaj/View/account/verify_otp.dart';
import 'package:wahaj/View/account/widget/account_container.dart';
import 'package:wahaj/View/widget/button/primary_button.dart';
import 'package:wahaj/View/widget/form/checkbox_field.dart';
import 'package:wahaj/View/widget/form/mobile_field.dart';
import 'package:wahaj/View/widget/form/password_field.dart';
import 'package:wahaj/View/widget/form/text_field.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController controller = TextEditingController();
  bool approve = false;

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
        title: AppLocalizations.of(context)!.signup,
        description: AppLocalizations.of(context)!.signupDescription,
        body: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: controller,
                label: AppLocalizations.of(context)!.fullName,
                hint: AppLocalizations.of(context)!.fullNameHint,
              ),
              CustomMobileNumberField(controller: controller),
              CustomPasswordField(
                  controller: controller,
                  hint: AppLocalizations.of(context)!.passwordHint),
              const SizedBox(height: 80,),
              PrimaryButton(title: AppLocalizations.of(context)!.signup, onTapFun: (){
                Navigator.push(context, MaterialPageRoute(builder: (builder) => const VerifyOTPCode()));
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
        ));
  }
}

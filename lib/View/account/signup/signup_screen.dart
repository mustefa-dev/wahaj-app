import 'package:flutter/material.dart';
import 'package:wahaj/View/account/widget/account_container.dart';
import 'package:wahaj/View/widget/button/primary_button.dart';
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
              CustomTextField(
                controller: controller,
                label: AppLocalizations.of(context)!.mobileNumber,
                hint: AppLocalizations.of(context)!.mobileNumberHint,
              ),
              CustomPasswordField(
                  controller: controller,
                  hint: AppLocalizations.of(context)!.passwordHint),
              const SizedBox(height: 80,),
              PrimaryButton(title: AppLocalizations.of(context)!.signup, onTapFun: (){}),
              // RichText(
              //   text: TextSpan(
              //       text: "stream up\n",
              //       style: TextStyle(fontSize: 16),
              //       children: [
              //         TextSpan(text: AppLocalizations.of(context)!.approveOn),
              //         TextSpan(text: AppLocalizations.of(context)!.serviceAndPrivacy),
              //       ]),
              // ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: AppLocalizations.of(context)!.password),
                    TextSpan(text: AppLocalizations.of(context)!.password),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}

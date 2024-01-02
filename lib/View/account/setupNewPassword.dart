import 'package:flutter/material.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class SetupNewPassword extends StatefulWidget {
  const SetupNewPassword({super.key});

  @override
  State<SetupNewPassword> createState() => _SetupNewPasswordState();
}

class _SetupNewPasswordState extends State<SetupNewPassword> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController password = TextEditingController();
  TextEditingController confirm = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
      title: AppLocalizations.of(context)!.createNewPassword,
      description: AppLocalizations.of(context)!.createNewPasswordDescription,
      body: Form(
        key: formKey,
        child: Column(
          children: [
            CustomPasswordField(
                controller: password,
                hint: AppLocalizations.of(context)!.password),
            CustomPasswordField(
                controller: password,
                confirm: true,
                hint: AppLocalizations.of(context)!.confirmPassword),

            PrimaryButton(title: AppLocalizations.of(context)!.create, onTapFun: () {
              if(formKey.currentState!.validate()) {
              }
              // Navigator.push(context, (route) =>)
            })
          ],
        ),
      ),
    );
  }
}

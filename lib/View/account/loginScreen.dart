import 'package:flutter/material.dart';
import 'package:wahaj/View/account/requestReset.dart';
import 'package:wahaj/View/account/signupScreen.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/account/widget/alredayHaveAccount.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/logoRoundedBox.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
      title: AppLocalizations.of(context)!.welcomeBackPleaseLogin,
      headerWidget: const RoundedLogoBox(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            CustomMobileNumberField(controller: mobile),
            CustomPasswordField(
                controller: password,
                hint: AppLocalizations.of(context)!.passwordHint,
              bottomWidget: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => const RequestResetPassword()));
                },
                child: Text(
                  AppLocalizations.of(context)!.forgetPassword,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
            const SizedBox(height: 102,),
            PrimaryButton(title: AppLocalizations.of(context)!.login, onTapFun: () {
            }),
            AlreadyHaveAnAccountCheck(press: () {
              Navigator.push(context, MaterialPageRoute(builder: (builder) => const SignupScreen()));
            })
          ],
        ),
      ),
    );
  }
}

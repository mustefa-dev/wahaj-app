import 'package:flutter/material.dart';
import 'package:wahaj/View/account/signup_screen.dart';
import 'package:wahaj/View/account/widget/account_container.dart';
import 'package:wahaj/View/account/widget/alreday_have_account.dart';
import 'package:wahaj/View/widget/button/primary_button.dart';
import 'package:wahaj/View/widget/custom/logo_rounded_box.dart';
import 'package:wahaj/View/widget/form/mobile_field.dart';
import 'package:wahaj/View/widget/form/password_field.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
      title: AppLocalizations.of(context)!.welcomeBackPleaseLogin,
      headerWidget: const RoundedLogoBox(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            CustomMobileNumberField(controller: controller),
            CustomPasswordField(
                controller: controller,
                hint: AppLocalizations.of(context)!.passwordHint),
            Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  AppLocalizations.of(context)!.forgetPassword,
                  style: Theme.of(context).textTheme.bodyLarge,
                )),
            const SizedBox(height: 102,),
            PrimaryButton(title: AppLocalizations.of(context)!.login, onTapFun: () {}),
            AlreadyHaveAnAccountCheck(press: () {
              Navigator.push(context, MaterialPageRoute(builder: (builder) => const SignupScreen()));
            })
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Provider/AuthorizationProvider.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/account/widget/alreadyHaveAccount.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/logoRoundedBox.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey<FormState> formKey = GlobalKey();
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthorizationProvider>(context, listen: false);
    return AccountContainer(
      title: "welcomeBackPleaseLogin".tr,
      headerWidget: const RoundedLogoBox(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            CustomMobileNumberField(controller: provider.phone),
            CustomPasswordField(
                controller: provider.password,
                hint: "passwordHint".tr,
              bottomWidget: GestureDetector(
                onTap: () {
                  Navigator.of(context, rootNavigator: true).pushNamed("/forgetPassword");
                },
                child: Text(
                  "forgetPassword".tr,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
            if (message != null)
              Padding(
                padding: const EdgeInsets.only(top: 5.0),
                child: Text(
                  message!,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
          ],
        ),
      ),
      bottomWidget: Column(
        children: [
          loading ? const Center(child: CircularProgressIndicator(),) : PrimaryButton(title: "login".tr, onTapFun: () async {
            Navigator.of(context, rootNavigator: true).pushNamed("/layout");

            // if (formKey.currentState!.validate()) {
            //   setState(() {
            //     loading = true;
            //     message = null;
            //   });
            //   await provider.login().then((value) {
            //     Navigator.of(context, rootNavigator: true).pushNamed("/layout");
            //   }).catchError((error) {
            //     setState(() {
            //       message = error;
            //     });
            //   }).whenComplete(() {
            //     setState(() {
            //       loading = false;
            //     });
            //   });
            // }
          }),
          AlreadyHaveAnAccountCheck(press: () {
            Navigator.of(context, rootNavigator: true).pushNamed("/signup");
          })
        ],
      ),
    );
  }
}

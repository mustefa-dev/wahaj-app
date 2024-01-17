import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/checkboxField.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';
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
        title: "createAccount".tr,
        description: "signupDescription".tr,
        body: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomMobileNumberField(controller: mobile),
              CustomPasswordField(
                  controller: password,
                  hint: "passwordHint".tr
              ),
            ],
          ),
        ),
      bottomWidget: Column(
        children: [
          PrimaryButton(title: "signup".tr, onTapFun: (){
            // Just to check validation message
            if(formKey.currentState!.validate()) {
              if(approve) {
                Navigator.of(context, rootNavigator: true)
                    .pushNamed("/verifyOTP", arguments: {'status': OTPVerificationStatus.signup},);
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
                    TextSpan(text: "approveOn".tr, style: Theme.of(context).textTheme.labelMedium),
                    TextSpan(text: "serviceAndPrivacy".tr, style: Theme.of(context).textTheme.headlineSmall),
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

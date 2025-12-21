import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/checkboxField.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';
import 'package:wahaj/View/widget/form/textField.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool approve = false;
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    final AuthorizationController authorizationController = Get.find();
    return AccountContainer(
        title: "createAccount".tr,
        description: "signupDescription".tr,
        body: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: authorizationController.fullName,
                label: "fullName".tr,
                hint: "fullNameHint".tr,
                keyboard: TextInputType.name,
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: authorizationController.emailController,
                label: "email".tr,
                hint: "emailHint".tr,
                keyboard: TextInputType.emailAddress,
              ),
              const SizedBox(height: 8),
              CustomMobileNumberField(controller: authorizationController.phone),
              CustomPasswordField(
                  controller: authorizationController.password,
                  hint: "passwordHint".tr
              ),
            ],
          ),
        ),
      bottomWidget: Column(
        children: [
          if (message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: message!.contains("success") ? Colors.green : Colors.red,
                ),
              ),
            ),
          loading ? const Center(child: CircularProgressIndicator.adaptive(),) : PrimaryButton(title: "signup".tr, onTapFun: () async {
            if(formKey.currentState!.validate()) {
              if(approve) {
                setState(() {
                  loading = true;
                  message = null;
                });
                await authorizationController.register().then((value) {
                  Navigator.of(context, rootNavigator: true)
                      .pushNamedAndRemoveUntil("/layout", (route) => false);
                }).catchError((error) {
                  setState(() {
                    message = error?.toString() ?? "unknownError".tr;
                  });
                }).whenComplete(() {
                  setState(() {
                    loading = false;
                  });
                });
              } else {
                setState(() {
                  message = "approveOnPrivacyPolicy".tr;
                });
              }
            }
          }),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomCheckboxField(
                  check: approve,
                  onChanged: (value) {
                    setState(() {
                      approve = value ?? false;
                    });
                  }
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushNamed("/privacyPolicy");
                  },
                  child: Text.rich(
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    TextSpan(
                      children: [
                        TextSpan(text: "approveOn".tr, style: Theme.of(context).textTheme.labelMedium),
                        TextSpan(text: " ${"serviceAndPrivacy".tr}", style: Theme.of(context).textTheme.headlineSmall),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),

    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';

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
      title: "createNewPassword".tr,
      description: "createNewPasswordDescription".tr,
      body: Form(
        key: formKey,
        child: Column(
          children: [
            CustomPasswordField(
                controller: password,
                hint: "password".tr),
            CustomPasswordField(
                controller: confirm,
                confirm: true,
                hint: "confirmPassword".tr),
          ],
        ),
      ),
      bottomWidget: PrimaryButton(title: "create".tr, onTapFun: () {
        if(formKey.currentState!.validate()) {
        }
      }),
    );
  }
}

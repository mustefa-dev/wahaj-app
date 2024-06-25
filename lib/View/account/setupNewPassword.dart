import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';

class SetupNewPassword extends StatefulWidget {
  const SetupNewPassword({super.key});

  @override
  State<SetupNewPassword> createState() => _SetupNewPasswordState();
}

class _SetupNewPasswordState extends State<SetupNewPassword> {
  final AuthorizationController authorizationController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool loading = false;
  String? message;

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
                controller: authorizationController.password,
                hint: "password".tr),
            CustomPasswordField(
                controller: authorizationController.confirm,
                confirm: true,
                hint: "confirmPassword".tr),
          ],
        ),
      ),
      bottomWidget: Column(
        children: [
          if (message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                message!.tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          loading
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : PrimaryButton(
                  title: "create".tr,
                  onTapFun: () async {
                    if (formKey.currentState!.validate()) {

                      if(authorizationController.password.text != authorizationController.confirm.text) {
                        setState(() {
                          message = "passwordNotMatch";
                        });
                        return;
                      }

                      setState(() {
                        message = null;
                        loading = true;
                      });
                      await authorizationController
                          .updatePassword()
                          .then((value) async {
                        final StudentsController studentController = Get.find();
                        await studentController.fullDetails().then((value) {
                          if(studentController.student != null){
                            authorizationController.clearAccount();
                            Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/layout", (r)=> false);
                          }
                        });
                      }).catchError((error) {
                        setState(() {
                          message = error;
                        });
                      }).whenComplete(() {
                        setState(() {
                          loading = false;
                        });
                      });
                    }
                  }),
        ],
      ),
    );
  }
}

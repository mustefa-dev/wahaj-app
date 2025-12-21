import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Services/permission.dart';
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
  final AuthorizationController authorizationController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey();
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
      title: "welcomeBackPleaseLogin".tr,
      headerWidget: const RoundedLogoBox(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            CustomMobileNumberField(controller: authorizationController.phone),
            CustomPasswordField(
                controller: authorizationController.password,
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
          loading ? const Center(child: CircularProgressIndicator.adaptive(),) : PrimaryButton(title: "login".tr, onTapFun: () async {
            if (formKey.currentState!.validate()) {
              await requestNotificationPermissions();
              await requestLocationPermissions();

              if (await isLocationPermissionsGrand() &&
                  await isNotificationPermissionsGrand()) {
                setState(() {
                  loading = true;
                  message = null;
                });
                await authorizationController.login().then((value) async {
                  // GET STUDENT DETAILS AFTER LOGIN

                  final StudentsController studentController = Get.find();
                  await studentController.fullDetails().then((value) {
                    if (studentController.student != null) {
                      authorizationController.clearAccount();
                      Navigator.of(context, rootNavigator: true)
                          .pushNamedAndRemoveUntil("/layout", (r) => false);
                    }
                  });
                }).catchError((error) {
                  setState(() {
                    message = error?.toString() ?? "unknownError";
                  });
                }).whenComplete(() {
                  setState(() {
                    loading = false;
                  });
                });
              }  else {
                openAppSettings();
              }
            }
          }),
          AlreadyHaveAnAccountCheck(press: () {
            Navigator.of(context, rootNavigator: true).pushNamed("/signup");
          })
        ],
      ),
    );
  }
}

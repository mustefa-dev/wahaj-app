import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/UsersController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/profile/widget/dialog.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';

class UpdatePasswordPage extends StatefulWidget {
  const UpdatePasswordPage({super.key});

  @override
  State<UpdatePasswordPage> createState() => _UpdatePasswordPageState();
}

class _UpdatePasswordPageState extends State<UpdatePasswordPage> {
  final UsersController usersController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(140), // Set this height
          child: SettingProfileAppBar(title: "safety",)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CustomPasswordField(controller: usersController.previous, label: "previousPassword", hint: 'previousPasswordHint', ),
                      const SizedBox(height: 20,),
                      CustomPasswordField(controller: usersController.password, label: "newPassword", hint: 'newPasswordHint', ),
                      CustomPasswordField(controller: usersController.confirm, label: "confirmNewPassword", hint: 'confirmNewPasswordHint', confirm: true,),
                      const SizedBox(height: 20,),
                    ],
                  ),
                ),
              ),
             Column(
                children: [
                  Text("changePasswordNote".tr, style: Theme.of(context).textTheme.bodyLarge,),
                  const SizedBox(height: 10,),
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
                      : PrimaryButton(title: "changePassword", onTapFun: () async {

                    if (formKey.currentState!.validate()) {

                      if(usersController.password.text != usersController.confirm.text) {
                        setState(() {
                          message = "passwordNotMatch";
                        });
                        return;
                      }

                      setState(() {
                        message = null;
                        loading = true;
                      });

                      await usersController
                          .changePassword()
                          .then((value) {
                        showDialog(
                            context: context,
                            builder: (BuildContext context) => const CustomUpdateDialog(description: "passwordHasBeenChanged", update: "loginUsingNewPassword")).whenComplete(() {
                              usersController.clear();
                              Navigator.pop(context);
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
                  const SizedBox(height: 10,),
                  Text("doYouForgetYourPassword".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall,),
                  const SizedBox(height: 40,),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
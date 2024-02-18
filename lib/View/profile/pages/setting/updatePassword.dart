import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/profile/pages/widget/appbar.dart';
import 'package:wahaj/View/profile/widget/dialog.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/passwordField.dart';

class UpdatePasswordPage extends StatefulWidget {
  const UpdatePasswordPage({super.key});

  @override
  State<UpdatePasswordPage> createState() => _UpdatePasswordPageState();
}

class _UpdatePasswordPageState extends State<UpdatePasswordPage> {
  GlobalKey<FormState> key = GlobalKey();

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
          key: key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    CustomPasswordField(controller: TextEditingController(), label: "previousPassword", hint: 'previousPasswordHint', ),
                    CustomPasswordField(controller: TextEditingController(), label: "newPassword", hint: 'newPasswordHint', ),
                    CustomPasswordField(controller: TextEditingController(), label: "confirmNewPassword", hint: 'confirmNewPasswordHint', ),
                  ],
                ),
              ),
             Column(
                children: [
                  Text("changePasswordNote".tr, style: Theme.of(context).textTheme.bodyLarge,),
                  const SizedBox(height: 10,),
                  PrimaryButton(title: "changePassword", onTapFun: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) => const CustomUpdateDialog(description: "passwordHasBeenChanged", update: "loginUsingNewPassword"));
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
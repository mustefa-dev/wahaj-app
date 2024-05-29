import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/View/account/widget/alreadyHaveAccount.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/mobileField.dart';
import 'package:wahaj/Models/enum.dart';

class RequestResetPassword extends StatefulWidget {
  const RequestResetPassword({super.key});

  @override
  State<RequestResetPassword> createState() => _RequestResetPasswordState();
}

class _RequestResetPasswordState extends State<RequestResetPassword> {
  final AuthorizationController authorizationController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool loading = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light ? Theme.of(context).primaryColorLight : Theme.of(context).primaryColorDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 100,
                width: MediaQuery.of(context).size.width,
                alignment: Alignment.topCenter,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/images/forget_password_bg.png"), fit: BoxFit.cover, alignment: Alignment.center)
                ),
                child: const SizedBox()
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height - 100,
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
                decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(32))
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("forgetYourPassword".tr, style: Theme.of(context).textTheme.displayLarge,),
                            const SizedBox(height: 8,),
                            Text("weWillSendYouOTP".tr, style: Theme.of(context).textTheme.bodyMedium,),
                            const SizedBox(height: 53,),
                            CustomMobileNumberField(controller: authorizationController.phone)
                          ],
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        loading ? const CircularProgressIndicator.adaptive() : PrimaryButton(title: "send".tr, onTapFun: () async {
                          if(formKey.currentState!.validate()) {
                            setState(() {
                              message = null;
                              loading = true;
                            });

                            await authorizationController.requestWhatsappPasswordReset().then((value) {
                              Navigator.of(context, rootNavigator: false).pushNamed("/verifyOTP", arguments: {'status': OTPVerificationStatus.resetPassword});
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
                        AlreadyHaveAnAccountCheck(
                            status: AccountBackRoute.forgetPassword,
                            press: () {
                              Navigator.of(context, rootNavigator: true).pushNamed("/login");
                            })
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


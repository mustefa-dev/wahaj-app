import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/View/account/widget/alreadyHaveAccount.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/form/textField.dart';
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
  bool success = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      authorizationController.clearAccount();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light ? Theme.of(context).primaryColorLight : Theme.of(context).primaryColorDark,
      body: Column(
        children: [
          Container(
            height: 150,
            width: size.width,
            alignment: Alignment.topCenter,
            decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/forget_password_bg.png"), fit: BoxFit.cover, alignment: Alignment.center)
            ),
            child: const SizedBox()
          ),
          Expanded(
            child: Container(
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
                          Text("resetPasswordEmailDesc".tr, style: Theme.of(context).textTheme.bodyMedium,),
                          const SizedBox(height: 53,),
                          if (success)
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  const Icon(Icons.check_circle, color: Colors.green, size: 48),
                                  const SizedBox(height: 12),
                                  Text(
                                    "resetEmailSent".tr,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            )
                          else
                            CustomTextField(
                              controller: authorizationController.emailController,
                              label: "email".tr,
                              hint: "emailHint".tr,
                              keyboard: TextInputType.emailAddress,
                            ),
                          if (message != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Text(
                                message!,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.red),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (!success)
                        loading
                          ? const CircularProgressIndicator.adaptive()
                          : PrimaryButton(title: "send".tr, onTapFun: () async {
                              if(formKey.currentState!.validate()) {
                                setState(() {
                                  message = null;
                                  loading = true;
                                });

                                await authorizationController.forgotPassword().then((value) {
                                  setState(() {
                                    success = true;
                                  });
                                }).catchError((error) {
                                  setState(() {
                                    message = error?.toString() ?? "unknownError".tr;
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
            ),
          )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/ProfileController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/UsersController.dart';
import 'package:wahaj/View/profile/form/mobileField.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/profile/form/textField.dart';
import 'package:wahaj/View/profile/widget/updateDialog.dart';
import 'package:wahaj/Models/enum.dart';

class PersonalInformationPage extends StatefulWidget {
  const PersonalInformationPage({super.key});

  @override
  State<PersonalInformationPage> createState() =>
      _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  final StudentsController studentsController = Get.find();
  final UsersController usersController = Get.find();
  final ProfileController profileController = Get.find();
  final AuthorizationController auth = Get.find();
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  bool loading = false;
  String? message;

  @override
  void initState() {
    setState(() {
      usersController.name.text = studentsController.student!.name;
      usersController.mobile.text = studentsController.student!.mobile;
      usersController.email.text = studentsController.student!.email;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "personalAccount",
            updatedPop: true,
          )),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Form(
                key: key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      controller: usersController.name,
                      hint: 'fullName'.tr,
                      label: 'fullName'.tr,
                      onPressed: () async {
                        if (usersController.name.text.isNotEmpty &&
                            (usersController.name.text !=
                                studentsController.student!.name)) {
                          setState(() {
                            loading = true;
                            message = null;
                          });

                          await profileController.updateName(usersController.name.text).then((value) {
                            auth.changeName(usersController.name.text);
                            studentsController.changeName(usersController.name.text);
                            studentsController.student!.name = usersController.name.text;
                            showDialog(
                                context: context,
                                builder: (BuildContext context) => CustomUpdateDialog(
                                  description: "nameChanged",
                                  update: usersController.name.text,
                                ));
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


                      }
                    ),
                    Text(
                      "settingFullNameDesc".tr,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    CustomMobileNumberField(
                      controller: usersController.mobile,
                      onPressed: () async {
                        if (usersController.mobile.text.isNotEmpty &&
                            (usersController.mobile.text !=
                                studentsController.student!.mobile)) {
                          setState(() {
                            loading = true;
                            message = null;
                          });

                          await usersController.changeMobile().then((value) {
                            auth.changePhoneNumber(usersController.mobile.text);
                            studentsController.changePhoneNumber(usersController.mobile.text);
                            studentsController.student!.mobile = usersController.mobile.text;
                            showDialog(
                                context: context,
                                builder: (BuildContext context) =>
                                    CustomUpdateDialog(
                                      description: "mobileChanged",
                                      update: usersController.mobile.text,
                                      onTap: () {
                                        Navigator.of(context, rootNavigator: true)
                                            .pushNamed("/verifyOTP", arguments: {
                                          'status': OTPVerificationStatus.update
                                        });
                                      },
                                    ));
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
                      },
                    ),
                    Text(
                      "settingMobileDesc".tr,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    CustomTextField(
                        controller: usersController.email,
                        hint: 'emailAddressHint'.tr,
                        label: 'emailAddress'.tr,
                        onPressed: () async {
                          if (usersController.email.text.isNotEmpty &&
                              (usersController.email.text !=
                                  studentsController.student!.email)) {
                            setState(() {
                              loading = true;
                              message = null;
                            });
                            await usersController.changeEmail().then((value) {
                              auth.changeEmail(usersController.email.text);
                              studentsController.changeEmail(usersController.email.text);
                              studentsController.student!.email = usersController.email.text;
                              showDialog(
                                  context: context,
                                  builder: (BuildContext context) =>
                                      CustomUpdateDialog(
                                          description: "emailChanged",
                                          update: usersController.email.text));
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
                    Text(
                      "settingEmailDesc".tr,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (loading)
            const Padding(
              padding: EdgeInsets.only(bottom: 50.0),
              child: Center(
                child: CircularProgressIndicator.adaptive(),
              ),
            ),
          if (message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: Text(
                message!.tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/View/profile/form/mobileField.dart';
import 'package:wahaj/View/profile/pages/widget/appbar.dart';
import 'package:wahaj/View/profile/form/textField.dart';
import 'package:wahaj/View/profile/widget/dialog.dart';
import 'package:wahaj/models/enum.dart';

class PersonalInformationPage extends StatelessWidget {
  const PersonalInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingController settingController = Get.find();
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(140), // Set this height
          child: SettingProfileAppBar(title: "personalAccount",)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(controller: settingController.name, hint: 'fullName'.tr, label: 'fullName'.tr, onPressed: () => showDialog(
              context: context,
              builder: (BuildContext context) => CustomUpdateDialog(description: "nameChanged", update: settingController.name.text,)
            ),),
            Text("settingFullNameDesc".tr, style: Theme.of(context).textTheme.bodySmall,),
            const SizedBox(height: 30,),
            CustomMobileNumberField(controller: settingController.mobile, onPressed: () => showDialog(
                context: context,
                builder: (BuildContext context) => CustomUpdateDialog(description: "mobileChanged", update: settingController.mobile.text, onTap: () {
                  final AuthorizationController auth = Get.find();
                  auth.phone.text = settingController.mobile.text;
                  Navigator.of(context, rootNavigator: true).pushNamed("/verifyOTP", arguments: {'status': OTPVerificationStatus.update});
                },
            )),),
            Text("settingMobileDesc".tr, style: Theme.of(context).textTheme.bodySmall,),
            const SizedBox(height: 30,),
            CustomTextField(controller: settingController.email, hint: 'emailAddressHint'.tr, label: 'emailAddress'.tr, onPressed: () => showDialog(
                context: context,
                builder: (BuildContext context) => CustomUpdateDialog(description: "emailChanged", update: settingController.email.text))
            ),
            Text("settingEmailDesc".tr, style: Theme.of(context).textTheme.bodySmall,),
          ],
        ),
      ),
    );
  }
}

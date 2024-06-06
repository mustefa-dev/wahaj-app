import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';

class WahajLicences extends StatefulWidget {
  const WahajLicences({super.key});

  @override
  State<WahajLicences> createState() => _LicencesState();
}

class _LicencesState extends State<WahajLicences> {
  final SettingController settingController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "license",
            showLogo: true,
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: Text(
                  "termsOfUse".tr,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              "termsOfUseDesc".tr,
              style: Theme.of(context)
                  .textTheme
                  .displaySmall!
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(
              height: 10,
            ),
            if(settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'privacy_policy_ar' : 'privacy_policy_en')) != null) Text(
              settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'privacy_policy_ar' : 'privacy_policy_en'))['value'],
              textAlign: TextAlign.justify,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

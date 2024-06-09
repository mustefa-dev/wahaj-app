import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';

class WhoWeAre extends StatefulWidget {
  const WhoWeAre({super.key});

  @override
  State<WhoWeAre> createState() => _WhoWeAreState();
}

class _WhoWeAreState extends State<WhoWeAre> {
  final SettingController settingController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "whoWeAre",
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
                  "whoWeAre".tr,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            ),
            if(settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'about_us_ar' : 'about_us_en')) != null) Text(
              settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'about_us_ar' : 'about_us_en'))['value'],
              textAlign: TextAlign.justify,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

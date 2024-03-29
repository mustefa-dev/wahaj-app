import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/profile/pages/widget/appbar.dart';
import 'package:wahaj/models/SupportInformation.dart';

class WahajLicences extends StatefulWidget {
  const WahajLicences({super.key});

  @override
  State<WahajLicences> createState() => _LicencesState();
}

class _LicencesState extends State<WahajLicences> {
  List<SupportInformation> list = [
    SupportInformation(title: "condition1", description: "condition1Desc"),
    SupportInformation(title: "condition2", description: "condition2Desc"),
    SupportInformation(title: "condition3", description: "condition3Desc"),
    SupportInformation(title: "condition4", description: "condition4Desc"),
    SupportInformation(title: "condition5", description: "condition5Desc"),
    SupportInformation(title: "condition6", description: "condition6Desc"),
    SupportInformation(title: "condition7", description: "condition7Desc"),
  ];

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
            ...List.generate(
                list.length,
                (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 5.0),
                      child: RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: "${index + 1}. ${list[index].title.tr} : ",
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(fontWeight: FontWeight.w400)),
                        TextSpan(
                            text: list[index].description.tr,
                            style: Theme.of(context).textTheme.bodySmall)
                      ])),
                    ))
          ],
        ),
      ),
    );
  }
}

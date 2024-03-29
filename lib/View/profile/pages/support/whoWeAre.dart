import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/profile/pages/widget/appbar.dart';
import 'package:wahaj/models/SupportInformation.dart';

class WhoWeAre extends StatefulWidget {
  const WhoWeAre({super.key});

  @override
  State<WhoWeAre> createState() => _WhoWeAreState();
}

class _WhoWeAreState extends State<WhoWeAre> {
  List<SupportInformation> list = [
    SupportInformation(
        title: "feature1",
        description: "feature1Desc"),
    SupportInformation(
        title: "feature2",
        description: "feature2Desc"),
    SupportInformation(
        title: "feature3",
        description: "feature3Desc"),
  ];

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
            Text(
              "appDesc".tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              "appFeatures".tr,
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

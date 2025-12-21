import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';

class BriefAboutTeacher extends StatelessWidget {
  const BriefAboutTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    final BundlesController bundlesController = Get.find();
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Text(
        Get.locale!.languageCode == "ar" ? bundlesController.bundleDetails!.teacherDescriptionAR : bundlesController.bundleDetails!.teacherDescriptionEN,
        style: Theme.of(context).textTheme.displaySmall,
      ),
    );
  }
}

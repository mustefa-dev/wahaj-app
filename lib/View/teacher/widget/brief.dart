import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';

class BriefAboutTeacher extends StatelessWidget {
  const BriefAboutTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Text(
        Get.locale!.languageCode == "ar" ? coursesController.courseDetails!.teacherDescriptionAR : coursesController.courseDetails!.teacherDescriptionEN,
        style: Theme.of(context).textTheme.displaySmall,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SchoolsController.dart';
import 'package:wahaj/Controller/StagesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/form/selectField.dart';

class ThirdStep extends StatefulWidget {
  final GlobalKey<FormState> form;
  const ThirdStep({super.key, required this.form});

  @override
  State<ThirdStep> createState() => _ThirdStepState();
}

class _ThirdStepState extends State<ThirdStep> {
  final SchoolsController schoolsController = Get.find();
  final StagesController stagesController = Get.find();
  final StudentsController studentsController = Get.find();
  Future? _future;

  getSchoolList() async {
    return await schoolsController.schoolsList(studentsController.district!.id).whenComplete(() async {
      await stagesController.stageList();
    });
  }

  @override
  void initState() {
    _future = getSchoolList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final StudentsController studentsController = Get.find();
    return FutureBuilder(
        future: _future,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: CircularProgressIndicator.adaptive(),
              ),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const NoDataErrorException();
          }
          return Form(
            key: widget.form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSelectField(
                  selected: studentsController.school,
                  label: "school".tr,
                  hint: "schoolHint".tr,
                  list: schoolsController.schools,
                  onChanged: (item) {
                    setState(() {
                      studentsController.school = item;
                    });
                  },
                ),
                CustomSelectField(
                  selected: studentsController.stage,
                  label: "stage".tr,
                  hint: "stageHint".tr,
                  list: stagesController.stages,
                  onChanged: (item) {
                    setState(() {
                      studentsController.stage = item;
                    });
                  },
                ),
              ],
            ),
          );
        });
  }
}

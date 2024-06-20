import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/GovernoratesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/widget/form/selectField.dart';
import 'package:wahaj/Models/Information.dart';

class SecondStep extends StatefulWidget {
  final GlobalKey<FormState> form;
  const SecondStep({super.key, required this.form});

  @override
  State<SecondStep> createState() => _SecondStepState();
}

class _SecondStepState extends State<SecondStep> {

  @override
  Widget build(BuildContext context) {
    final StudentsController studentsController = Get.find();
    final GovernoratesController governoratesController = Get.find();
    return Form(
      key: widget.form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSelectField(
            selected: studentsController.governorate,
            label: "governorate".tr,
            hint: "governorateHint".tr,
            list: governoratesController.governorates.map((e) => Information(id: e.id, title: Get.locale!.languageCode == "ar" ? e.nameAR : e.nameEN)).toList(),
            onChanged: (item) {
              setState(() {
                studentsController.governorate = item;
                studentsController.district = null;
              });
            },
          ),
          if(studentsController.governorate != null) CustomSelectField(
            selected: studentsController.district,
            label: "district".tr,
            hint: "districtHint".tr,
            list: governoratesController.governorates.firstWhere((element) => element.id == studentsController.governorate!.id).cities!.map((e) => Information(id: e.id, title: Get.locale!.languageCode == "ar" ? e.nameAR : e.nameEN)).toList(),
            onChanged: (item) {
              setState(() {
                studentsController.district = item;
              });
            },
          )
        ],
      ),
    );
  }
}

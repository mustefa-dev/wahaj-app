import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/GovernoratesController.dart';
import 'package:wahaj/Controller/StudentController.dart';
import 'package:wahaj/View/widget/form/selectField.dart';
import 'package:wahaj/models/informationModal.dart';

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
            controller: studentsController.gouvernante,
            label: "governorate".tr,
            hint: "governorateHint".tr,
            list: governoratesController.governorates.map((e) => InformationModal(id: e.id, title: Get.locale!.languageCode == "ar" ? e.name_ar : e.name_en)).toList(),
            onChanged: (item) {
              setState(() {
                studentsController.gouvernante = item;
              });
            },
          ),
          if(studentsController.gouvernante != null) CustomSelectField(
            controller: studentsController.district,
            label: "district".tr,
            hint: "districtHint".tr,
            list: governoratesController.governorates.firstWhere((element) => element.id == studentsController.gouvernante!.id).cities!.map((e) => InformationModal(id: e.id, title: Get.locale!.languageCode == "ar" ? e.name_ar : e.name_en)).toList(),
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

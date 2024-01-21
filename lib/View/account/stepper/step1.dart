import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/widget/form/imagePicker.dart';
import 'package:wahaj/View/widget/form/textField.dart';

class FirstStep extends StatelessWidget {
  final GlobalKey<FormState> form;
  const FirstStep({super.key, required this.form});

  @override
  Widget build(BuildContext context) {
    final StudentsController studentsController = Get.find();
    return Form(
      key: form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(alignment: Alignment.center,child: FormImagePicker(onChange: (image) {
            studentsController.select = image;
          })),
          const SizedBox(height: 25,),
          CustomTextField(
            controller: studentsController.name,
            label: "fullName".tr,
            hint: "fullNameHint".tr,
          ),
          CustomTextField(
            controller: studentsController.email,
            keyboard: TextInputType.emailAddress,
            label: "emailAddress".tr,
            hint: "emailAddressHint".tr,
          ),
        ],
      ),
    );
  }
}

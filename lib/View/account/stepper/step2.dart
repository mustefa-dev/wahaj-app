import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/widget/form/selectField.dart';
import 'package:wahaj/models/informationModal.dart';

class SecondStep extends StatefulWidget {
  const SecondStep({super.key});

  @override
  State<SecondStep> createState() => _SecondStepState();
}

class _SecondStepState extends State<SecondStep> {
  GlobalKey<FormState> key = GlobalKey<FormState>();
  TextEditingController gouvernante = TextEditingController();
  TextEditingController district = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSelectField(
            controller: gouvernante,
            label: "governorate".tr,
            hint: "governorateHint".tr,
            list: [
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
            ],
          ),
          CustomSelectField(
            controller: district,
            label: "district".tr,
            hint: "districtHint".tr,
            list: [
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
            ],
          )
        ],
      ),
    );
  }
}

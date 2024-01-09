import 'package:flutter/material.dart';
import 'package:wahaj/View/widget/form/selectField.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/informationModal.dart';

class SecondStep extends StatefulWidget {
  const SecondStep({Key? key}) : super(key: key);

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
          // "governorate": "Governorate",
          // "governorateHint": "Choose your governorate",
          // "school": "School",
          // "schoolHint": "Choose your school"
          CustomSelectField(
            controller: gouvernante,
            label: AppLocalizations.of(context)!.governorate,
            hint:  AppLocalizations.of(context)!.governorateHint,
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
            label: AppLocalizations.of(context)!.district,
            hint:  AppLocalizations.of(context)!.districtHint,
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

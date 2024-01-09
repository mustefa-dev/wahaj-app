import 'package:flutter/material.dart';
import 'package:wahaj/View/widget/form/selectField.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/informationModal.dart';

class ThirdStep extends StatefulWidget {
  const ThirdStep({super.key});

  @override
  State<ThirdStep> createState() => _ThirdStepState();
}

class _ThirdStepState extends State<ThirdStep> {
  GlobalKey<FormState> key = GlobalKey<FormState>();
  TextEditingController school = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSelectField(
            controller: school,
            label: AppLocalizations.of(context)!.school,
            hint:  AppLocalizations.of(context)!.schoolHint,
            list: [
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
              InformationModal(id: "0", title: "title1"),
            ],
          ),
        ],
      ),
    );
  }
}

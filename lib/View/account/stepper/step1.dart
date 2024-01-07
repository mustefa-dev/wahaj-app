import 'package:flutter/material.dart';
import 'package:wahaj/View/widget/form/imagePicker.dart';
import 'package:wahaj/View/widget/form/textField.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class FirstStep extends StatefulWidget {
  const FirstStep({super.key});

  @override
  State<FirstStep> createState() => _FirstStepState();
}

class _FirstStepState extends State<FirstStep> {
  GlobalKey<FormState> key = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Align(alignment: Alignment.center,child: FormImagePicker()),
          const SizedBox(height: 25,),
          CustomTextField(
            controller: name,
            label: AppLocalizations.of(context)!.fullName,
            hint: AppLocalizations.of(context)!.fullNameHint,
          ),
          CustomTextField(
            controller: email,
            keyboard: TextInputType.emailAddress,
            label: AppLocalizations.of(context)!.emailAddress,
            hint: AppLocalizations.of(context)!.emailAddressHint,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wahaj/View/widget/form/formContainer.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class CustomMobileNumberField extends StatelessWidget {
  final TextEditingController controller;
  const CustomMobileNumberField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return FieldContainer(
      controller: controller,
      label: AppLocalizations.of(context)!.mobileNumber,
      hint: AppLocalizations.of(context)!.mobileNumberHint,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        LengthLimitingTextInputFormatter(11),
      ],
      validator: (value) {
        if (value!.isEmpty) {
          return "${AppLocalizations.of(context)!.field} ${AppLocalizations.of(context)!.mobileNumber} ${AppLocalizations.of(context)!.isRequired}";
        } else if (!(((value.startsWith('07') || value.startsWith('٠٧')) &&
                value.length == 11) ||
            ((value.startsWith('7') || value.startsWith('٧')) &&
                value.length == 10) ||
            ((value.startsWith('+9647') || value.startsWith('+٩٦٤٧')) &&
                value.length == 14))) {
          return AppLocalizations.of(context)!.inValidMobileNumber;
        } else if(value != "07815555555") {
          return AppLocalizations.of(context)!.notRegisteredMobileNumber;
        }
        return null;
      },
    );
  }
}

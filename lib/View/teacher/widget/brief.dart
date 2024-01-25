import 'package:flutter/material.dart';

class BriefAboutTeacher extends StatelessWidget {
  const BriefAboutTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "سوف نتعلم في هذا المنهاج امور كثيرة وعدة باللغة العربية لكي تكون مستعد للأمتحانات القادمة",
      style: Theme.of(context).textTheme.displaySmall,
    );
  }
}

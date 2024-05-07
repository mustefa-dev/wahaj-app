import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';

class ExitExamDialog extends StatelessWidget {
  const ExitExamDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        height: 350,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: 60,
            height: 60,
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.07),
                borderRadius: BorderRadius.circular(16)
              ),
              child: SvgPicture.asset("assets/svg/exit.svg"),
            ),
            Text("exitFromExam".tr, textAlign: TextAlign.center,style: Theme.of(context).textTheme.displayMedium,),
            Column(
              children: [
                SecondaryButton(title: "exit", onTapFun: () {
                  Navigator.of(context).pushNamedAndRemoveUntil("/layout",(r) => false);
                }),
                const SizedBox(height: 20,),
                PrimaryButton(title: "resumeExam", onTapFun: () {
                  Navigator.pop(context);
                })
              ],
            )
          ],
        ),
      ),
    );
  }
}
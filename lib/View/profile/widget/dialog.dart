import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class CustomUpdateDialog extends StatelessWidget {
  final String description;
  final String update;
  final VoidCallback? onTap;
  const CustomUpdateDialog({super.key, required this.description, required this.update, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Theme.of(context).cardColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(text: "${description.tr} ", style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 17)),
                  TextSpan(text: update.tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 17)),
                ],
              ),
            ),
            const SizedBox(height: 30,),
            PrimaryButton(title: "done", onTapFun: () {
              Navigator.pop(context);
              if(onTap != null) {
                onTap!();
              }
            })
          ],
        ),
      ),
    );
  }
}

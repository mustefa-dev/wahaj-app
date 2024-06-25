import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:lottie/lottie.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class ExceptionScreen extends StatelessWidget {
  final Exceptions status;
  const ExceptionScreen({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            Column(
              children: [
                Lottie.asset("assets/animated/empty.json", width: 200),
                const SizedBox(height: 40,),
                Text("${status.name.tr} ... ", textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,),
              ],
            ),

            if(status == Exceptions.notFound) PrimaryButton(title: 'done', onTapFun: () {
               Navigator.pop(context);
            }) else const SizedBox()
          ],
        ),
      ),
    );
  }
}

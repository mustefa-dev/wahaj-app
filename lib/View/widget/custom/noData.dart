import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:lottie/lottie.dart';

class NoDataErrorException extends StatelessWidget {
  const NoDataErrorException({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset("assets/animated/empty.json", width: 100),
            const SizedBox(height: 15,),
            Text("noInformationAddedYet".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall,),
          ],
        ),
      ),
    );
  }
}

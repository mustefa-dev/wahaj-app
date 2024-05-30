import 'package:flutter/material.dart';
import 'package:wahaj/Models/StudyPlan.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class StudyPlanDetails extends StatelessWidget {
  final StudyPlanModal plan;
  const StudyPlanDetails({Key? key, required this.plan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'plans'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageWidget(
              width: MediaQuery.of(context).size.width,
              height: 300,
              image: plan.image,
              radius: 12,
            ),
            const SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(plan.title, style: Theme.of(context).textTheme.displaySmall,),
            ),
            Text(plan.text, style: Theme.of(context).textTheme.bodySmall,)
          ],
        ),
      ),
    );
  }
}


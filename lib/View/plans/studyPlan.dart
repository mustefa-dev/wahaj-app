import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudySchedules,.dart';
import 'package:wahaj/View/plans/details.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class StudyPlanScreen extends StatefulWidget {
  const StudyPlanScreen({super.key});

  @override
  State<StudyPlanScreen> createState() => _StudyPlanScreenState();
}

class _StudyPlanScreenState extends State<StudyPlanScreen> {
  final StudySchedulesController schedulesController = Get.find();
  Future? _future;

  getStudyPlan() async => schedulesController.studyPlan();

  @override
  void initState() {
    _future = getStudyPlan();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'plans'),
      ),
      body: FutureBuilder(future: _future, builder: (ctx, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator.adaptive(),);
        } else if(snapshot.hasError) {
          print(snapshot.error);
        return const NoDataErrorException();
        }
        return schedulesController.list.isEmpty ? const NoDataErrorException() : SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              children: schedulesController.list.map((e) => GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => StudyPlanDetails(plan: e)));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    border: Border.all(width: 0.8, color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(14)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ImageWidget(
                        width: MediaQuery.of(context).size.width,
                        height: 200,
                        image: e.image,
                        radius: 12,
                      ),
                      const SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.displaySmall,),
                      ),
                      Text(e.text, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall,)
                    ],
                  ),
                ),
              )).toList(),
            )
        );
      })
    );
  }
}

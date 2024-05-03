import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudySchedules,.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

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
          return Text(snapshot.error!.toString());
        }
        return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              children: schedulesController.list.map((e) => Container(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(14)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 200,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(e.image),
                          fit: BoxFit.fill
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Text(e.title, style: Theme.of(context).textTheme.displaySmall,),
                    ),
                    Text(e.text, style: Theme.of(context).textTheme.bodySmall,)
                  ],
                ),
              )).toList(),
            )
        );
      })
    );
  }
}

import 'package:flutter/material.dart';
import 'package:wahaj/View/exams/widget/custom/lastResult.dart';
import 'package:wahaj/View/exams/widget/custom/subjects.dart';
import 'package:wahaj/View/exams/widget/custom/topThree.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopThreeExamWidget(),
              SizedBox(height: 20,),
              LastExamResult(),
              SizedBox(height: 20,),
              ExamSubjectList()
            ],
          ),
        ),
      ),
    );
  }
}

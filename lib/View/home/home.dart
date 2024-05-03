import 'package:flutter/material.dart';
import 'package:wahaj/View/home/widget/subject.dart';
import 'package:wahaj/View/home/widget/teacherWidget.dart';
import 'package:wahaj/View/home/widget/appbar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            LayoutHeaderWidget(),
            // Section Body
            SizedBox(height: 35,),
            TeacherWidget(),
            SizedBox(height: 25,),
            SubjectWidget(),
            SizedBox(height: 200,),
          ],
        ),
      ),
    );
  }
}
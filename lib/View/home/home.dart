import 'package:flutter/material.dart';
import 'package:wahaj/View/home/widget/blog.dart';
import 'package:wahaj/View/home/widget/subject.dart';
import 'package:wahaj/View/home/widget/topRatedTeacher.dart';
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
            SizedBox(height: 25,),
            SubjectWidget(),
            SizedBox(height: 25,),
            TopRatedTeacherWidget(),
            SizedBox(height: 25,),
            RecentBlogsWidget(),
            SizedBox(height: 200,),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Controller/LocaleProvider.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/home/widget/subject.dart';
import 'package:wahaj/View/home/widget/teacherWidget.dart';
import 'package:wahaj/View/home/widget/appbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CoursesController coursesController = Get.find();
  Future? _courseFuture;

  getTopRatedCourses() async => await coursesController.topRatedCoursesList();


  @override
  void initState() {
    _courseFuture = getTopRatedCourses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    var provider = Provider.of<LocaleProvider>(context, listen: true);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(size.width, 330),
        child: const LayoutHeaderWidget(),
      ),
      body: Container(
        color: Theme.of(context).cardColor,
        margin: const EdgeInsets.only(top: 20, bottom: 60),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ElevatedButton.icon(
                onPressed: () =>
                    Provider.of<LocaleProvider>(context, listen: false)
                        .changeLanguage(),
                icon: const Icon(Icons.translate),
                label: Text(provider.locale == const Locale('en')
                    ? 'العربية'
                    : 'English'),
              ),
              // Section Header
              Padding(
                padding: primaryPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("ourTeacher".tr, style: Theme.of(context).textTheme.displayMedium,),
                    Row(
                      children: [
                        Text("viewAll".tr, style: Theme.of(context).textTheme.headlineSmall,),
                        const SizedBox(width: 4,),
                        SvgPicture.asset("assets/svg/arrow.svg"),
                      ],
                    ),
                  ],
                ),
              ),

              // Section Body
              FutureBuilder(future: _courseFuture, builder: (builder, snapshot) {
                if(snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator.adaptive();
                } else if (snapshot.hasError) {
                  return const SizedBox();
                }
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 327,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: coursesController.courses.map((e) => TeacherWidget(item: e)).toList(),
                  ),
                );
              }),
              const SizedBox(height: 25,),
              const SubjectWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

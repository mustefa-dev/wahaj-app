import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Services/utils.dart';

class SyllabicWidget extends StatelessWidget {
  const SyllabicWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).disabledColor,
                    border:
                    Border.all(width: 1, color: Colors.grey.shade300)),
                child:
                SvgPicture.asset("assets/svg/clock_dash.svg"),
              ),
              const SizedBox(width: 8,),
              Expanded(
                child: Text(
                  "سوف یستغرغ منك ${getLocalizeDuration(coursesController.courseDetails!.courseDuration)}  لتکمیل هذه المنهج بافضل صورة",
                  maxLines: 2,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16,),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).disabledColor,
                    border:
                    Border.all(width: 1, color: Colors.grey.shade300)),
                child:
                SvgPicture.asset("assets/svg/book2.svg"),
              ),
              const SizedBox(width: 8,),
              Expanded(
                child: Text(
                  coursesController.courseDetails!.courseDescription,
                  maxLines: 2,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

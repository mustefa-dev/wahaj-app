import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class TeacherProfileAppBar extends StatelessWidget {
  const TeacherProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          child: Container(
            height: 150,
            width: size.width,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
                color: Color(0xFF0A9997),
                image: DecorationImage(
                    image: AssetImage("assets/images/teacher_bg.png")),
                borderRadius:
                BorderRadius.vertical(bottom: Radius.circular(22))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    if(Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                        border: Border.all(
                            width: 0.7, color: Theme.of(context).cardColor)),
                    child: SvgPicture.asset("assets/svg/arrow2.svg"),
                  ),
                ),
                Text(
                  "ست مريم ال علي",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Container(
                  width: 44,
                  height: 44,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.transparent,
                      border: Border.all(
                          width: 0.7, color: Theme.of(context).cardColor)),
                  child: SvgPicture.asset("assets/svg/menu.svg"),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          right: 0,
          left: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  SvgPicture.asset("assets/svg/watch.svg"),
                  const SizedBox(
                    width: 8,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "experienceYears".tr,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Text(
                        "5 سنوات",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                width: 106,
                height: 106,
                padding: const EdgeInsets.all(5),
                margin: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF559467),
                    border: Border.all(
                        width: 8, color: Theme.of(context).cardColor)),
                child: Image.asset(
                  "assets/images/teacher.png",
                  alignment: Alignment.center,
                ),
              ),
              Row(
                children: [
                  SvgPicture.asset("assets/svg/eye.svg"),
                  const SizedBox(
                    width: 8,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "lectureNumber".tr,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Text(
                        "+20",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}

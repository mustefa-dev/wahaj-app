import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class StudentProfileAppBar extends StatelessWidget {
  const StudentProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          child: Container(
            height: 180,
            width: size.width,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Color(0xFF0A9997),
              image: DecorationImage(
                  image: AssetImage("assets/images/teacher_bg.png")),
            ),
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (Navigator.canPop(context)) {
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
                      child: Transform.flip(flipX: (Get.locale!.languageCode == "en"), child: SvgPicture.asset("assets/svg/arrow2.svg")),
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
        ),
        Positioned(
          top: 160,
          bottom: 0,
          right: 0,
          left: 0,
          child: Container(
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(22)))
          ),
        ),

        Positioned(
          top: 120,
          right: 0,
          left: 0,
          child: Container(
          width: 106,
          height: 106,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF559467),
              border: Border.all(
                  width: 8, color: Theme.of(context).cardColor)),
          child: Image.asset(
            "assets/images/teacher.png",
            alignment: Alignment.center,
          ),
        ),)
      ],
    );
  }
}

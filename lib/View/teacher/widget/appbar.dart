import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class TeacherProfileAppBar extends StatelessWidget {
  final String name;
  final String lectureNumber;
  final String stage;
  final String? image;
  const TeacherProfileAppBar({super.key, required this.name, required this.lectureNumber, required this.stage, required this.image});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          child: Container(
            height: size.width > 576 ? 160 : 140,
            width: size.width,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
                color: Color(0xFF0A9997),
                image: DecorationImage(
                    image: AssetImage("assets/images/teacher_bg.png") ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(22))),
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                      child: Transform.flip(flipX: (Get.locale!.languageCode == "en"), child: SvgPicture.asset("assets/svg/arrow2.svg")),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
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
          bottom: 0,
          right: 0,
          left: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Row(
                    children: [
                      SvgPicture.asset("assets/svg/watch.svg"),
                      const SizedBox(
                        width: 8,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "stage".tr,
                            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                              fontSize: 12
                            ),
                          ),
                          Text(
                            stage,
                            style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                fontSize: 12
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 106,
                  height: 106,
                  padding: const EdgeInsets.all(5),
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF559467),
                      border: Border.all(
                          width: 8, color: Theme.of(context).cardColor),
                    image: (image != null) ? DecorationImage(image: NetworkImage(image!), fit: BoxFit.fill) : const DecorationImage(image: AssetImage("assets/images/teacher.png"))
                  ),
                  child: const SizedBox(),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      children: [
                        SvgPicture.asset("assets/svg/eye.svg"),
                        const SizedBox(
                          width: 8,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "lectureNumber".tr,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                    fontSize: 12
                                ),
                              ),
                              Text(
                                lectureNumber,
                                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                    fontSize: 12
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

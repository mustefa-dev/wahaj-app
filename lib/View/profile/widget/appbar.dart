import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SettingProfileAppBar extends StatelessWidget {
  final String title;
  final bool? showMenu;
  final bool? showLogo;
  final Widget? bottom;
  const SettingProfileAppBar({super.key, required this.title, this.showMenu, this.showLogo, this.bottom});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          child: Container(
            height: size.width > 400 ? 180 : 150,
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
                  (Navigator.canPop(context)) ? GestureDetector(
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
                              width: 0.7,
                              color: Theme.of(context).cardColor)),
                      child: Transform.flip(flipX: (Get.locale!.languageCode == "en"), child: SvgPicture.asset("assets/svg/arrow2.svg")),
                    ),
                  ) : const SizedBox(),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Text(
                      title.tr,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  (showMenu == null) ? Container(
                    width: 44,
                    height: 44,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                        border: Border.all(
                            width: 0.7, color: Theme.of(context).cardColor)),
                    child: SvgPicture.asset("assets/svg/menu.svg"),
                  ) : const SizedBox(width: 30,),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: size.width > 400 ? 160 : 130,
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

        if(showLogo != null)  Positioned(
          right: 0,
          left: 0,
          bottom: 0,
          child: Container(
            width: 106,
            height: 106,
            padding: const EdgeInsets.all(5),
            margin: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).primaryColor,
                border: Border.all(
                    width: 8, color: Theme.of(context).cardColor)),
            child: SvgPicture.asset(
              "assets/svg/logo.svg",
              alignment: Alignment.center,
            ),
          ),
        ),

        if(bottom != null) bottom!

      ],
    );
  }
}

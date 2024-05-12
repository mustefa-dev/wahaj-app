import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final bool? bgDefault;
  final bool? showMenu;
  const CustomAppBar(
      {super.key, required this.title, this.bgDefault, this.showMenu});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      height: 140,
      width: size.width,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: bgDefault != null
            ? Colors.transparent
            : Theme.of(context).cardColor,
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            (Navigator.canPop(context))
                ? GestureDetector(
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
                              width: 0.7, color: bgDefault != null ? Theme.of(context).cardColor : Theme.of(context).colorScheme.secondaryContainer,)),
                      child: Transform.flip(
                          flipX: (Get.locale!.languageCode == "en"),
                          child: SvgPicture.asset("assets/svg/arrow2.svg", color: bgDefault != null ? Colors.white : Theme.of(context).colorScheme.secondaryContainer,
                          )),
                    ),
                  )
                : const SizedBox(
                    width: 80,
                  ),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                title.tr,
                style: bgDefault != null
                    ? Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .copyWith(color: Colors.white)
                    : Theme.of(context).textTheme.displaySmall!.copyWith(
                    fontSize: 18
                ),
              ),
            ),
            (showMenu == null)
                ? const SizedBox(
                    width: 44,
                  )
                : Container(
                    width: 44,
                    height: 44,
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                        border: Border.all(
                            width: 0.7,
                            color: Theme.of(context)
                                .colorScheme
                                .secondaryContainer)),
                    child: SvgPicture.asset(
                      "assets/svg/menu.svg",
                      color: Theme.of(context).colorScheme.secondaryContainer,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

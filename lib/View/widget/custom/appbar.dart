import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final bool? bgDefault;
  const CustomAppBar({super.key, required this.title, this.bgDefault});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      height: 140,
      width: size.width,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: bgDefault != null
            ? Colors.transparent
            : Theme.of(context).cardColor,
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                          color: const Color.fromRGBO(255, 255, 255, 0.15),
                          border: Border.all(
                            width: 1,
                            color: Theme.of(context).disabledColor,
                          )),
                      child: Transform.flip(
                          flipX: (Get.locale!.languageCode == "en"),
                          child: SvgPicture.asset(
                            "assets/svg/arrow2.svg",
                            color: bgDefault != null
                                ? Colors.white
                                : Theme.of(context)
                                    .colorScheme
                                    .secondaryContainer,
                          )),
                    ),
                  )
                : const SizedBox(
                    width: 80,
                  ),
            SizedBox(
              width: size.width * 0.6,
              child: Text(
                title.tr,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                maxLines: 1,
                style: bgDefault != null
                    ? Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .copyWith(color: Colors.white, fontSize: 16)
                    : Theme.of(context)
                        .textTheme
                        .displaySmall!
                        .copyWith(fontSize: 16),
              ),
            ),
            const SizedBox(
              width: 44,
              height: 44,
            ),
          ],
        ),
      ),
    );
  }
}

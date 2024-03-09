import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/Theme/constant.dart';

class AccountContainer extends StatelessWidget {
  final String title;
  final String? description;
  final Widget body;
  final String? iconPath;
  final Widget? headerWidget;
  final Widget bottomWidget;
  const AccountContainer({super.key, required this.title, this.description, required this.body, required this.bottomWidget, this.iconPath, this.headerWidget});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.width,
          padding: pageContentPadding,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [
                0.2,
                0.4,
                0.7,
                0.9,
              ],
              colors: Theme.of(context).brightness == Brightness.light ? [
                const Color(0xFF92CECD).withOpacity(0.2),
                const Color(0xFF92CECD).withOpacity(0.5),
                const Color(0xFFFFD396).withOpacity(0.5),
                const Color(0xFFFFD396).withOpacity(0.2),
              ] : [
                const Color.fromRGBO(146, 206, 205, 0.14),
                const Color.fromRGBO(146, 206, 205, 0.18),
                const Color.fromRGBO(255, 211, 150, 0.18),
                const Color.fromRGBO(255, 211, 150, 0.14)
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      if(headerWidget != null) ...[
                        headerWidget!,
                        const SizedBox(height: 30,),
                      ],
                      if(iconPath != null) ...[
                        SvgPicture.asset(iconPath!, width: 275, height: 221,),
                        const SizedBox(height: 30,),
                      ],
                      Align(alignment: Get.locale!.languageCode == 'ar' ? Alignment.topRight : Alignment.topLeft,child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayLarge,),
                          if(description != null) Text(description!, style: Theme.of(context).textTheme.bodyMedium,),
                          const SizedBox(height: 70,),
                        ],
                      )),
                      body,
                    ],
                  ),
                  bottomWidget,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

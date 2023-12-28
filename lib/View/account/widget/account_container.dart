import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/Theme/constant.dart';

class AccountContainer extends StatelessWidget {
  final String title;
  final String? description;
  final Widget body;
  final String? iconPath;
  final Widget? headerWidget;
  const AccountContainer({super.key, required this.body, required this.title, this.description, this.iconPath, this.headerWidget});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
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
            colors: [
              const Color(0xFF92CECD).withOpacity(0.2),
              const Color(0xFF92CECD).withOpacity(0.5),
              const Color(0xFFFFD396).withOpacity(0.5),
              const Color(0xFFFFD396).withOpacity(0.2),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if(headerWidget != null) ...[
                  headerWidget!,
                  const SizedBox(height: 56,)
                ],
                if(iconPath != null) ...[
                  Image.asset(iconPath!, width: 174.163, height: 174.163,),
                  const SizedBox(height: 57,)
                ],
                Align(alignment: Alignment.topRight,child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayLarge,),
                    if(description != null) Text(description!, style: Theme.of(context).textTheme.bodyMedium,),
                  ],
                )),
                const SizedBox(height: 48,),
                body,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

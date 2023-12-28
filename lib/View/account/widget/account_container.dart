import 'package:flutter/material.dart';
import 'package:wahaj/Theme/constant.dart';

class AccountContainer extends StatelessWidget {
  final String title;
  final String description;
  final Widget body;
  const AccountContainer({super.key, required this.body, required this.title, required this.description});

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.displayLarge,),
                Text(description, style: Theme.of(context).textTheme.bodyMedium,),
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

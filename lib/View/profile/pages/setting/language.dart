import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Controller/LocaleProvider.dart';
import 'package:wahaj/View/profile/form/checkbox.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  List<String> list = ["arabic", "english"];
  String? language = Get.locale!.languageCode == "ar" ? "arabic" : "english";

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(140), // Set this height
          child: SettingProfileAppBar(title: "language",)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(list.length, (index) => Container(
            width: size.width,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFF099997).withOpacity(0.07)
            ),
            child: Row(
              children: [
                CustomCheckBox(
                  value: list[index],
                  group: language!,
                  onChange: (String? value) {
                    setState(() {
                      language = value;
                    });
                    Provider.of<LocaleProvider>(context, listen: false)
                        .changeLanguage();
                  },
                ),
                Text(list[index].tr, style: Theme.of(context).textTheme.displaySmall,)
              ],
            ),
          )),
        ),
      ),
    );
  }
}

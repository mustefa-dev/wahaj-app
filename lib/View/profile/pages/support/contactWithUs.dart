import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/Models/Contact.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';

class ContactWithUs extends StatefulWidget {
  const ContactWithUs({super.key});

  @override
  State<ContactWithUs> createState() => _ContactWithUsState();
}

class _ContactWithUsState extends State<ContactWithUs> {
  List<Contact> list = [
    Contact(name: "instagram", value: "@wahaj", icon: "instagram", url: "url"),
    Contact(name: "facebook", value: "wahaj", icon: "facebook", url: "url"),
    Contact(name: "web", value: "wahaj.com", icon: "web", url: "url"),
    Contact(name: "email", value: "wahaj.com", icon: "email", url: "url"),
    Contact(name: "mobileNumber", value: "077 0000 000", icon: "phone", url: "url"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "contactWithUs",
            showLogo: true,
          )),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Text("contactWithUs".tr, style: Theme.of(context).textTheme.displayMedium,),
                  ),
                  Text("contactWithUsDesc".tr, style: Theme.of(context).textTheme.bodySmall,),
                  const SizedBox(height: 20,),
                  ...list.map((e) => Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        color: e.name == "mobileNumber" ? Theme.of(context).cardColor : Theme.of(context).primaryColor.withOpacity(0.07),
                        borderRadius: BorderRadius.circular(14),
                        border: e.name == "mobileNumber" ? Border.all(width: 1, color: Theme.of(context).disabledColor) : null
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              color: e.name == "mobileNumber" ? Theme.of(context).cardColor : Theme.of(context).primaryColor,
                              borderRadius: BorderRadius.circular(12)
                          ),
                          child: SvgPicture.asset("assets/svg/${e.icon}.svg"),
                        ),
                        const SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.name.tr, style: Theme.of(context).textTheme.displaySmall,),
                            const SizedBox(height: 3,),
                            Text(e.value, style: Theme.of(context).textTheme.bodySmall,),
                          ],
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              padding: buttonPadding,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  border: Border.all(width: 1, color: Theme.of(context).disabledColor),
                  borderRadius: BorderRadius.circular(46)
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset("assets/svg/whatsapp.svg"),
                  const SizedBox(width: 10,),
                  Text('contactWithUs'.tr, style: Theme.of(context).textTheme.headlineMedium,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
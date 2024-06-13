import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/Models/Contact.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';

class ContactWithUs extends StatefulWidget {
  const ContactWithUs({super.key});

  @override
  State<ContactWithUs> createState() => _ContactWithUsState();
}

class _ContactWithUsState extends State<ContactWithUs> {
  final SettingController settingController = Get.find();
  List<Contact> list = [];
  Future? _future;

  requestContact() async => settingController.getSetting('contact_us').then((value) {
    getContactInformation();
  });

  getContactInformation() {
    if (settingController.list
            .firstWhereOrNull((element) => element['key'] == 'contact_us') !=
        null) {
      final data = json.decode(settingController.list.firstWhereOrNull(
          (element) => element['key'] == 'contact_us')['value']);
      setState(() {
        list = [
          Contact(
              name: "instagram",
              value: "Wahaj",
              icon: "instagram",
              url: data['instagram']),
          Contact(
              name: "facebook",
              value: "Wahaj",
              icon: "facebook",
              url: data['facebook']),
          Contact(
              name: "web",
              value: data['website'],
              icon: "web",
              url: data['website']),
          Contact(
              name: "email",
              value: data['email'],
              icon: "email",
              url: data['email']),
          Contact(
              name: "mobileNumber",
              value: data['phonenumber'],
              icon: "phone",
              url: data['phonenumber']),
        ];
      });
    }
  }

  @override
  void initState() {
    _future = requestContact();
    super.initState();
  }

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
        child: FutureBuilder(
          future: _future,
          builder: (ctx, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Center(child: CircularProgressIndicator.adaptive(),),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Text(
                          "contactWithUs".tr,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                      Text(
                        "contactWithUsDesc".tr,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      ...list.map((e) => GestureDetector(
                        onTap: () async {
                          if(e.name == "mobileNumber") {
                            await launchUrl(Uri(
                                scheme: 'tel',
                                path: e.value
                            ), mode: LaunchMode.platformDefault);
                          } else if(e.name == "email") {
                            await launchUrl(Uri(
                              scheme: 'mailto',
                              path: e.value,
                            ), mode: LaunchMode.platformDefault);
                          } else {
                            await launchUrl(Uri.parse(e.url),
                                mode:
                                LaunchMode.externalApplication);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                              color: e.name == "mobileNumber"
                                  ? Theme.of(context).cardColor
                                  : Theme.of(context)
                                  .primaryColor
                                  .withOpacity(0.07),
                              borderRadius: BorderRadius.circular(14),
                              border: e.name == "mobileNumber"
                                  ? Border.all(
                                  width: 1,
                                  color: Theme.of(context).disabledColor)
                                  : null),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    color: e.name == "mobileNumber"
                                        ? Theme.of(context).cardColor
                                        : Theme.of(context).primaryColor,
                                    borderRadius: BorderRadius.circular(12)),
                                child:
                                SvgPicture.asset("assets/svg/${e.icon}.svg"),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    e.name.tr,
                                    style:
                                    Theme.of(context).textTheme.displaySmall,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    e.value,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    await launchUrl(Uri.parse('tel:${list.firstWhere((element) => element.name == 'mobileNumber').value}'));
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    padding: buttonPadding,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        border: Border.all(
                            width: 1, color: Theme.of(context).disabledColor),
                        borderRadius: BorderRadius.circular(46)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset("assets/svg/whatsapp.svg"),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          'contactWithUs'.tr,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        )
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/Models/SettingItem.dart';
import 'package:wahaj/Models/Setting.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final StudentsController studentFullDetails = Get.find();
  final AuthorizationController authorizationController = Get.find();
  final SettingController settingController = Get.find();
  List<Setting> setting = [
    Setting(name: "account", list: [
      SettingItem(item: "personalAccount", navigate: "/personalInformation"),
      SettingItem(item: "subscription", navigate: "/subscriptions"),
      SettingItem(item: "favorite", navigate: "/personalInformation"),
    ]),
    Setting(name: "setting", list: [
      SettingItem(item: "language", navigate: "/language"),
      SettingItem(item: "video", navigate: "/video"),
      SettingItem(item: "safety", navigate: "/safety"),
      SettingItem(item: "darkTheme", navigate: "/personalInformation"),
    ]),
    Setting(name: "support", list: [
      SettingItem(item: "supportCenter", navigate: "/supportCenter"),
      SettingItem(item: "contactWithUs", navigate: "/personalInformation"),
      SettingItem(item: "whoWeAre", navigate: "/whoWeAre"),
      SettingItem(item: "license", navigate: "/license"),
    ]),
    Setting(name: "", list: [
      SettingItem(item: "logout", navigate: "/login"),
    ]),
  ];

  getSettingList() async => settingController.getSetting();

  @override
  void initState() {
    getSettingList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
              title: studentFullDetails.student!.name,
              bottom: Positioned(
                top: size.width > 576 ? 120 : 70,
                right: 0,
                left: 0,
                child: Container(
                  width: 106,
                  height: 106,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF559467),
                      border: Border.all(
                          width: 8, color: Theme.of(context).cardColor),
                      image: DecorationImage(
                          image: NetworkImage(
                        studentFullDetails.student!.image,
                      ))),
                ),
              ))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (studentFullDetails.student != null) ...[
              Text(
                studentFullDetails.student!.name,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall,
              ),
              Text(
                studentFullDetails.student!.email,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            Column(
              children: setting
                  .map((item) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 16,
                          ),
                          Text(
                            item.name.toString().tr,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 12),
                            decoration: BoxDecoration(
                                color:
                                    const Color(0xFF099997).withOpacity(0.07),
                                borderRadius: BorderRadius.circular(16)),
                            child: Column(
                              children: item.list
                                  .map((e) => GestureDetector(
                                        onTap: () async {
                                          if (e.item == "logout") {
                                            await authorizationController
                                                .logout()
                                                .then((v) {
                                              Navigator.of(context,
                                                      rootNavigator: true)
                                                  .pushNamed('/login');
                                            });
                                          } else {
                                            Navigator.of(context,
                                                    rootNavigator: true)
                                                .pushNamed(e.navigate);
                                          }
                                        },
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(e.item.tr),
                                                const Icon(
                                                  Icons.arrow_forward_ios,
                                                  size: 16,
                                                  color: Colors.black54,
                                                )
                                              ],
                                            ),
                                            if (item.list.indexOf(e) !=
                                                (item.list.length - 1))
                                              Divider(
                                                thickness: 1,
                                                height: 25,
                                                color: Colors.grey.shade300,
                                              )
                                          ],
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ),
                        ],
                      ))
                  .toList(),
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context,
                    rootNavigator: true)
                    .pushNamed('/deleteAccount');
              },
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                    vertical: 14, horizontal: 12),
                margin: const EdgeInsets.only(top: 25),
                decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(18)),
                child: Text("deleteAccount".tr, style: Theme.of(context).textTheme.labelSmall!.copyWith(fontSize: 16, fontWeight: FontWeight.w600),),
              ),
            ),
            const SizedBox(
              height: 150,
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/ThemeProvider.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/Models/SettingItem.dart';
import 'package:wahaj/Models/Setting.dart';
import 'package:wahaj/View/widget/custom/image.dart';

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
      SettingItem(item: "favorite", navigate: "/favoriteCourses"),
    ]),
    Setting(name: "setting", list: [
      SettingItem(item: "language", navigate: "/language"),
      SettingItem(item: "video", navigate: "/video"),
      SettingItem(item: "safety", navigate: "/safety"),
      SettingItem(item: "darkTheme", navigate: "/"),
    ]),
    Setting(name: "support", list: [
      SettingItem(item: "supportCenter", navigate: "/supportCenter"),
      SettingItem(item: "contactWithUs", navigate: "/contactWithUs"),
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
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(170), // Set this height
          child: SettingProfileAppBar(
              title: '',
              bottom: Positioned(
                top: size.width > 415 ? 120 : 80,
                right: 0,
                left: 0,
                child: ImageWidget(
                  width: 90,
                  height: 90,
                  shape: BoxShape.circle,
                  image: studentFullDetails.student!.image,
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
                studentFullDetails.student!.mobile,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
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
                                          } else if (e.item == "personalAccount"){
                                            final result = await Navigator.of(context,
                                                    rootNavigator: true)
                                                .pushNamed(e.navigate);

                                            if(result != null) {
                                              setState(() {

                                              });
                                            }
                                          } else if (e.item != "darkTheme"){
                                            Navigator.of(context,
                                                rootNavigator: true)
                                                .pushNamed(e.navigate);
                                          }
                                        },
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                              top: item.list.indexOf(e) == 0
                                                  ? 9
                                                  : 0,
                                              right: 12,
                                              left: 12,
                                              bottom: 9),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [

                                                  Text(e.item.tr),
                                                  if (e.item == 'darkTheme') Switch.adaptive(
                                                    value: themeProvider.isDarkMode,
                                                    onChanged: (value) {
                                                      final provider = Provider.of<ThemeProvider>(context, listen: false);
                                                      provider.toggleTheme(value);
                                                    },
                                                    activeColor: Theme.of(context).primaryColor

                                                  )
                                                  else
                                                    const Icon(
                                                      Icons.arrow_forward_ios,
                                                      size: 16,
                                                    )
                                                ],
                                              ),
                                              if (item.list.indexOf(e) !=
                                                  (item.list.length - 1))
                                                Divider(
                                                  thickness: 0.5,
                                                  height: 15,
                                                  color: Colors.grey.shade300,
                                                )
                                            ],
                                          ),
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
                Navigator.of(context, rootNavigator: true)
                    .pushNamed('/deleteAccount');
              },
              child: Container(
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                margin: const EdgeInsets.only(top: 25),
                decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(18)),
                child: Text(
                  "deleteAccount".tr,
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                ),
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

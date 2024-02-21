import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/models/SettingItem.dart';
import 'package:wahaj/models/SettingModal.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<SettingModal> setting = [
    SettingModal(name: "account", list: [
      SettingItem(item: "personalAccount", navigate: "/personalInformation"),
      SettingItem(item: "subscription", navigate: "/personalInformation"),
      SettingItem(item: "favorite", navigate: "/personalInformation"),
    ]),

    SettingModal(name: "setting", list: [
      SettingItem(item: "language", navigate: "/language"),
      SettingItem(item: "video", navigate: "/video"),
      SettingItem(item: "safety", navigate: "/safety"),
      SettingItem(item: "darkTheme", navigate: "/personalInformation"),
    ]),

    SettingModal(name: "support", list: [
      SettingItem(item: "supportCenter", navigate: "/personalInformation"),
      SettingItem(item: "contactWithUs", navigate: "/personalInformation"),
      SettingItem(item: "whoWeAre", navigate: "/personalInformation"),
      SettingItem(item: "license", navigate: "/personalInformation"),
    ])
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(170), // Set this height
          child: StudentProfileAppBar()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12,),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "احمد وحيد",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            Text(
              "mail@info.com",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Column(
              children: setting.map((item) => Column(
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
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  decoration: BoxDecoration(
                      color: const Color(0xFF099997).withOpacity(0.07),
                      borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: item.list.map((e) => GestureDetector(
                      onTap: () {
                        Navigator.of(context, rootNavigator: true).pushNamed(e.navigate);
                      },
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(e.item.tr),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: Colors.black54,
                              )
                            ],
                          ),
                          if(item.list.indexOf(e) != (item.list.length -1)) Divider(
                            thickness: 1,
                            height: 25,
                            color: Colors.grey.shade200,
                          )
                        ],
                      ),
                    )).toList(),
                  ),
                ),

              ],)).toList(),
            ),
            const SizedBox(height: 150,)
          ],
        ),
      ),
    );
  }
}

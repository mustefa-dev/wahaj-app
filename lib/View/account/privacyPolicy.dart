import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  final SettingController settingController = Get.find();
  Future? _future;

  getSettingList() async => settingController.getSetting((Get.locale!.languageCode == 'ar' ? 'privacy_policy_ar' : 'privacy_policy_en'));

  @override
  void initState() {
    _future = getSettingList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "privacyPolicy",
            showLogo: true,
          )),
      body: FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: CircularProgressIndicator.adaptive(),
              ),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const NoDataErrorException();
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Text(
                      "termsOfUse".tr,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Text(
                  "termsOfUseDesc".tr,
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall!
                      .copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(
                  height: 10,
                ),
                if(settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'privacy_policy_ar' : 'privacy_policy_en')) != null) Text(
                  settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'privacy_policy_ar' : 'privacy_policy_en'))['value'],
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}

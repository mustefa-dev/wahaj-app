import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/form/textField.dart';
import 'package:wahaj/Models/SupportCenterQuestionItem.dart';

class SupportCenter extends StatefulWidget {
  const SupportCenter({super.key});

  @override
  State<SupportCenter> createState() => _SupportCenterState();
}

class _SupportCenterState extends State<SupportCenter> {
  final SettingController settingController = Get.find();
  List<SupportCenterQuestionItem> _data = [];
  TextEditingController controller = TextEditingController();
  Future? _future;

  onSearchTextChanged()  {
    List<SupportCenterQuestionItem> searched = [];

    if (controller.text.isEmpty) {
      return _data;
    }
    for (var userDetail in _data) {
      if (userDetail.headerValue.contains(controller.text) || userDetail.expandedValue.contains(controller.text)) {
        searched.add(userDetail);
      }
    }
    return searched;
  }

  requestQuestions() async => settingController.getSetting((Get.locale!.languageCode == 'ar' ? 'common_questions_ar' : 'common_questions_en')).then((value) {
    getQuestions();
  });

  getQuestions() {
    if (settingController.list
        .firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'common_questions_ar' : 'common_questions_en')) !=
        null) {
      final data = json.decode(settingController.list.firstWhereOrNull(
              (element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'common_questions_ar' : 'common_questions_en'))['value']);

      data.forEach((item) {
        _data.add( SupportCenterQuestionItem(
          headerValue: item['question'],
          expandedValue: (item['answer'] is String )? item['answer'] : item['answer'].map((e) => "- $e \n").toString()
        ));
      });

      setState(() {});
    }
  }

  String? getContactInformation() {
    if (settingController.list
        .firstWhereOrNull((element) => element['key'] == 'contact_us') !=
        null) {
      final data = json.decode(settingController.list.firstWhereOrNull(
              (element) => element['key'] == 'contact_us')['value']);
      return data['phonenumber'];
    } else {
      return null;
    }
  }


  @override
  void initState() {
    _future = requestQuestions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "supportCenter",
            showLogo: true,
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FutureBuilder(
              future: _future,
              builder: (context, snapshot) {
                if(snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.0),
                    child: Center(child: CircularProgressIndicator.adaptive(),),
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Text("commonQuestions".tr, style: Theme.of(context).textTheme.displayMedium,),
                      ),
                    ),
                    CustomTextField(controller: controller, label: 'search', hint: 'searchInSupportCenter', onChanged: (value) {
                      setState(() {
                      });
                    },),
                    Container(
                        width: size.width,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: const Color(0xFF099997).withOpacity(0.07)),
                        child: ExpansionPanelList(
                          elevation: 0,
                          dividerColor: Colors.grey.shade400,
                          expansionCallback: (int index, bool isExpanded) {
                            setState(() {
                              _data[index].isExpanded = isExpanded;
                            });
                          },
                          children: onSearchTextChanged().map<ExpansionPanel>((SupportCenterQuestionItem item) {
                            return ExpansionPanel(
                              backgroundColor: Colors.transparent,
                              headerBuilder: (BuildContext context, bool isExpanded) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      item.isExpanded = !item.isExpanded;
                                    });
                                  },
                                  child: ListTile(
                                    title: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(child: Text(item.headerValue, style: Theme.of(context).textTheme.displaySmall,)),
                                        Icon(Icons.keyboard_arrow_down, color: Theme.of(context).disabledColor)
                                      ],
                                    ),
                                  ),
                                );
                              },
                              body: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Text(item.expandedValue, textAlign: TextAlign.justify, style: Theme.of(context).textTheme.bodySmall,)),
                              isExpanded: item.isExpanded,
                            );
                          }).toList(),
                        )),
                  ],
                );
              }
            ),
            const SizedBox(height: 40,),
            Column(children: [
              Text("contactWithUsForYourNeed".tr, style: Theme.of(context).textTheme.displaySmall,),
              Padding(
                padding: const EdgeInsets.only(top: 10.0, bottom: 20),
                child: Text("contactWithUsForYourNeedDesc".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall,),
              ),
              if(getContactInformation() != null) GestureDetector(
                onTap: () async {
                  await launchUrl(Uri.parse('tel:${getContactInformation()}'));
                },
                child: Container(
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
              ),
            ],)
          ],
        ),
      ),
    );
  }
}
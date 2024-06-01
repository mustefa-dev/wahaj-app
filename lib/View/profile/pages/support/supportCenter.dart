import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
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
  final List<SupportCenterQuestionItem> _data = List.generate(5, (index) => SupportCenterQuestionItem(
    headerValue: 'السوال الاول',
    expandedValue: 'تطبيقنا هو منصة تعليمية متقدمة تهدف إلى تسهيل عملية التعلم وتوفير تجربة تعليمية فريدة. نحن نفهم تحديات الحياة اليومية والضغوطات الدراسية، ولذلك قمنا بتصميم تطبيقنا ليكون رفيقًا موثوقًا يقدم المساعدة في رحلة التعلم.',
  ));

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
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Text("commonQuestions".tr, style: Theme.of(context).textTheme.displayMedium,),
                    ),
                  ),
                  CustomTextField(controller: TextEditingController(), label: 'search', hint: 'searchInSupportCenter'),
                  Container(
                      width: size.width,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color(0xFF099997).withOpacity(0.07)),
                      child: ExpansionPanelList(
                        elevation: 0,
                        dividerColor: Colors.grey.shade300,
                        expansionCallback: (int index, bool isExpanded) {
                          setState(() {
                            _data[index].isExpanded = isExpanded;
                          });
                        },
                        children: _data.map<ExpansionPanel>((SupportCenterQuestionItem item) {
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
                                      Text(item.headerValue, style: Theme.of(context).textTheme.displaySmall,),
                                      Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade300,)
                                    ],
                                  ),
                                ),
                              );
                            },
                            body: Text(item.expandedValue, style: Theme.of(context).textTheme.bodySmall,),
                            isExpanded: item.isExpanded,
                          );
                        }).toList(),
                      )),
                ],
              ),
            ),
            Column(children: [
              Text("contactWithUsForYourNeed".tr, style: Theme.of(context).textTheme.displaySmall,),
              Text("contactWithUsForYourNeedDesc".tr, style: Theme.of(context).textTheme.bodySmall,),
              const SizedBox(height: 20,),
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
            ],)
          ],
        ),
      ),
    );
  }
}
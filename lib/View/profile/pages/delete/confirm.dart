import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/Models/SupportCenterQuestionItem.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/profile/widget/confirmDelete.dart';
import 'package:wahaj/View/profile/widget/deleteAccountDialog.dart';

class ConfirmAccountDeletion extends StatefulWidget {
  const ConfirmAccountDeletion({super.key});

  @override
  State<ConfirmAccountDeletion> createState() => _ConfirmAccountDeletionState();
}

class _ConfirmAccountDeletionState extends State<ConfirmAccountDeletion> {
  final List<SupportCenterQuestionItem> _data = List.generate(5, (index) =>
      SupportCenterQuestionItem(
        headerValue: 'السوال الاول',
        expandedValue: 'تطبيقنا هو منصة تعليمية متقدمة تهدف إلى تسهيل عملية التعلم وتوفير تجربة تعليمية فريدة. نحن نفهم تحديات الحياة اليومية والضغوطات الدراسية، ولذلك قمنا بتصميم تطبيقنا ليكون رفيقًا موثوقًا يقدم المساعدة في رحلة التعلم.',
      ));

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
      backgroundColor: Theme
          .of(context)
          .cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(130), // Set this height
          child: SettingProfileAppBar(
            title: "deleteAccount",
          )),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Text("whyYouWantToDeleteAccount".tr, style: Theme
                            .of(context)
                            .textTheme
                            .displayMedium,),
                      ),
                    ),
                    Container(
                        width: size.width,
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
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
                          children: _data.map<ExpansionPanel>((
                              SupportCenterQuestionItem item) {
                            return ExpansionPanel(
                              backgroundColor: Colors.transparent,
                              headerBuilder: (BuildContext context,
                                  bool isExpanded) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      item.isExpanded = !item.isExpanded;
                                    });
                                  },
                                  child: ListTile(
                                    title: Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Text(item.headerValue, style: Theme
                                            .of(context)
                                            .textTheme
                                            .displaySmall,),
                                        Icon(Icons.keyboard_arrow_down,
                                          color: Colors.grey.shade300,)
                                      ],
                                    ),
                                  ),
                                );
                              },
                              body: Text(item.expandedValue, style: Theme
                                  .of(context)
                                  .textTheme
                                  .bodySmall,),
                              isExpanded: item.isExpanded,
                            );
                          }).toList(),
                        )),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: GestureDetector(
                onTap: () async {
                  bool? value = await showDialog(
                      context: context,
                      builder: (BuildContext context) =>
                      const DeleteAccountDialog());

                  if(!mounted) return;
                  if(value == true) {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) =>
                        const ConfirmAccountDeleteDialog());
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(
                      vertical: 14, horizontal: 12),
                  margin: const EdgeInsets.only(top: 25),
                  decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(18)),
                  child: Text("deleteAccount".tr, style: Theme
                      .of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontSize: 16, fontWeight: FontWeight.w600),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
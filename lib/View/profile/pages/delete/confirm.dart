import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/Models/SupportCenterQuestionItem.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/profile/widget/confirmDelete.dart';
import 'package:wahaj/View/profile/widget/deleteAccountDialog.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class ConfirmAccountDeletion extends StatefulWidget {
  const ConfirmAccountDeletion({super.key});

  @override
  State<ConfirmAccountDeletion> createState() => _ConfirmAccountDeletionState();
}

class _ConfirmAccountDeletionState extends State<ConfirmAccountDeletion> {
  final SettingController settingController = Get.find();
  List<SupportCenterQuestionItem> list = [];
  Future? _future;
  String? selected;
  String? message;

  requestReasons() async => settingController.getSetting((Get.locale!.languageCode == 'ar' ? 'account_deletion_reasons_ar' : 'account_deletion_reasons_en')).whenComplete(() {
    getReasons();
  });

  getReasons() {
    if(settingController.list.firstWhereOrNull((element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'account_deletion_reasons_ar' : 'account_deletion_reasons_en')) != null) {
      final data = json.decode(settingController.list.firstWhereOrNull(
              (element) => element['key'] == (Get.locale!.languageCode == 'ar' ? 'account_deletion_reasons_ar' : 'account_deletion_reasons_en'))['value']);

      data.forEach((item) {
        list.add(SupportCenterQuestionItem(headerValue: item['reason'], expandedValue: item['description'], isExpanded: false));
      });

      setState(() {});
    }
  }

  @override
  void initState() {
    _future = requestReasons();
    super.initState();
  }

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
        child: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator.adaptive());
            } else if(snapshot.hasData) {
              return const NoDataErrorException();
            }
            return list.isEmpty ? const NoDataErrorException() : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                              vertical: 14, horizontal: 12),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: const Color(0xFF099997).withOpacity(0.07)),
                          child: ExpansionPanelList(
                            elevation: 0,
                            dividerColor: Colors.grey.shade400,
                            children: list.map<ExpansionPanel>((SupportCenterQuestionItem item) {
                              return ExpansionPanel(
                                backgroundColor: Colors.transparent,
                                headerBuilder: (BuildContext context, bool isExpanded) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        item.isExpanded = !item.isExpanded;
                                        selected = item.headerValue;
                                        message = null;
                                      });
                                    },
                                    child: ListTile(
                                      title: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          if(selected == item.headerValue) const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 5.0),
                                            child: Icon(Icons.check),
                                          ),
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
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (message != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 50.0),
                    child: Text(
                      message!.tr,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 50.0),
                  child: GestureDetector(
                    onTap: () async {
                      if(selected == null) {
                        setState(() {
                          message = 'selectDeleteReason';
                        });
                        return;
                      }

                      bool? value = await showDialog(
                          context: context,
                          builder: (BuildContext context) =>
                          const DeleteAccountDialog());

                      if(!mounted) return;
                      if(value == true) {
                        showDialog(
                            // ignore: use_build_context_synchronously
                            context: context,
                            builder: (BuildContext context) => ConfirmAccountDeleteDialog(selected: selected!,));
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
            );
          }
        ),
      ),
    );
  }
}
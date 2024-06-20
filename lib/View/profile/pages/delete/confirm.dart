import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/profile/widget/confirmDelete.dart';
import 'package:wahaj/View/profile/widget/deleteAccountDialog.dart';

class ConfirmAccountDeletion extends StatefulWidget {
  const ConfirmAccountDeletion({super.key});

  @override
  State<ConfirmAccountDeletion> createState() => _ConfirmAccountDeletionState();
}

class _ConfirmAccountDeletionState extends State<ConfirmAccountDeletion> {
  String? selected;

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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(8, (index) => GestureDetector(
                            onTap: () {
                              setState(() {
                                selected = 'deleteReason${index + 1}';
                              });
                            },
                            child:Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text('deleteReason${index + 1}'.tr,
                                  textAlign: TextAlign.start,
                                  style: selected == 'deleteReason${index + 1}' ? Theme
                                      .of(context)
                                      .textTheme
                                      .headlineMedium : Theme
                                    .of(context)
                                    .textTheme
                                    .displaySmall,),
                                if(index < 7) Divider(
                                  thickness: 0.5,
                                  color: Colors.grey.shade400,
                                  height: 25,
                                )
                              ],
                            ),
                          )),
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
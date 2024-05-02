import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';

class DeleteAccount extends StatefulWidget {
  const DeleteAccount({super.key});

  @override
  State<DeleteAccount> createState() => _DeleteAccountState();
}

class _DeleteAccountState extends State<DeleteAccount> {
  final AuthorizationController authorizationController = Get.find();
  String? message;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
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
            Column(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Text("accountIssue".tr, style: Theme.of(context).textTheme.displayMedium,),
                  ),
                ),
                Text("accountIssueDesc".tr, style: Theme.of(context).textTheme.bodySmall,),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context,
                        rootNavigator: true)
                        .pushNamed('/supportCenter');
                  },
                  child: Container(
                      width: size.width,
                      margin: const EdgeInsets.symmetric(vertical: 24),
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color(0xFF099997).withOpacity(0.07)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("supportCenter".tr),
                          Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey.shade300,)
                        ],
                      )),
                ),
                if(message != null) Text(message!, style: Theme.of(context).textTheme.labelSmall,),
                loading ? const Center(child: CircularProgressIndicator.adaptive(),) : GestureDetector(
                    onTap: () async {
                      setState(() {
                        loading = true;
                      });
                      await authorizationController
                          .logout()
                          .then((v) {
                        Navigator.of(context,
                            rootNavigator: true)
                            .pushNamed('/login');
                      }).catchError((er) {
                        setState(() {
                          message = er;
                        });
                      })
                          .whenComplete(() {
                        setState(() {
                          loading = false;
                        });
                      });
                    },
                    child: Text("logout".tr, style: Theme.of(context).textTheme.headlineMedium,))
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context, rootNavigator: false).pushNamed("/confirmAccountDeletion");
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
            ),
          ],
        ),
      ),
    );
  }
}

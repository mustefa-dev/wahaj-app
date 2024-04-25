import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';

class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key,});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final AuthorizationController authorizationController = Get.find();
  bool logout = false;
  bool delete = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("logoutInsteadOfDelete".tr, style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 20,),
            Text("logoutInsteadOfDeleteDesc".tr, style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 17)),
            const SizedBox(height: 20,),
            if(message != null) Text(message!, style: Theme.of(context).textTheme.labelSmall,),
            Column(
              children: [
                delete ? const Center(child: CircularProgressIndicator.adaptive(),) : GestureDetector(
                  onTap: () async {
                    setState(() {
                      delete = true;
                    });

                    await authorizationController
                        .delete()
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
                        delete = false;
                      });
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 12),
                    margin: const EdgeInsets.only(top: 25),
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(18)),
                    child: Text("deleteAccount".tr, style: Theme.of(context).textTheme.labelSmall!.copyWith(fontSize: 16),),
                  ),
                ),
                logout ? const Center(child: CircularProgressIndicator.adaptive(),) : GestureDetector(
                  onTap: () async {
                    setState(() {
                      logout = true;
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
                        logout = false;
                      });
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 12),
                    margin: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(18)),
                    child: Text("logout".tr, style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontSize: 16, fontWeight: FontWeight.normal),),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

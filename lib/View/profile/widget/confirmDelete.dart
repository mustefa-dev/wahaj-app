import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';

class ConfirmAccountDeleteDialog extends StatefulWidget {
  final String selected;
  const ConfirmAccountDeleteDialog({super.key, required this.selected});

  @override
  State<ConfirmAccountDeleteDialog> createState() => _ConfirmAccountDeleteDialogState();
}

class _ConfirmAccountDeleteDialogState extends State<ConfirmAccountDeleteDialog> {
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
            Text("confirmAccountDeletion".tr, style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 20,),
            Text("confirmAccountDeletionDesc".tr, style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 17)),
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
                        .delete(widget.selected)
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
                        border: Border.all(width: 1, color: Theme.of(context).colorScheme.error),
                        borderRadius: BorderRadius.circular(18)),
                    child: Text("delete".tr, style: Theme.of(context).textTheme.labelSmall!.copyWith(fontSize: 16),),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    Navigator.pop(context);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 12),
                    margin: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(18)),
                    child: Text("cancel".tr, style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 16, fontWeight: FontWeight.normal),),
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

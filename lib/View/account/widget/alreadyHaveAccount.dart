import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/Models/enum.dart';

class AlreadyHaveAnAccountCheck extends StatelessWidget {
  final AccountBackRoute status;
  final void Function() press;
  const AlreadyHaveAnAccountCheck({
    super.key,
    this.status = AccountBackRoute.login,
    required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text((status == AccountBackRoute.login) ? "notHaveAccount".tr : (status == AccountBackRoute.forgetPassword) ? "backToPage".tr : "haveAccount".tr,
              style: Theme.of(context).textTheme.labelMedium),
          GestureDetector(
            onTap: press,
            child: Text((status == AccountBackRoute.login ? " ${"registerNow".tr}" : (status == AccountBackRoute.forgetPassword) ? "${"login".tr}" : "${"login".tr}"),
                style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/enum.dart';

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
          Text((status == AccountBackRoute.login) ? AppLocalizations.of(context)!.notHaveAccount : (status == AccountBackRoute.forgetPassword) ? AppLocalizations.of(context)!.backToPage : AppLocalizations.of(context)!.haveAccount,
              style: Theme.of(context).textTheme.labelMedium),
          GestureDetector(
            onTap: press,
            child: Text((status == AccountBackRoute.login ? AppLocalizations.of(context)!.registerNow : (status == AccountBackRoute.forgetPassword) ? AppLocalizations.of(context)!.login : AppLocalizations.of(context)!.login),
                style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
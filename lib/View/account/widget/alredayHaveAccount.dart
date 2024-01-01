import 'package:flutter/material.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class AlreadyHaveAnAccountCheck extends StatelessWidget {
  final bool login;
  final void Function() press;
  const AlreadyHaveAnAccountCheck({
    super.key,
    this.login = true,
    required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text((login ? AppLocalizations.of(context)!.notHaveAccount : AppLocalizations.of(context)!.haveAccount),
              style: Theme.of(context).textTheme.labelMedium),
          GestureDetector(
            onTap: press,
            child: Text(
                " ${(login ? AppLocalizations.of(context)!.registerNow : AppLocalizations.of(context)!.login)}",
                style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
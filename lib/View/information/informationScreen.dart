import 'package:flutter/material.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class InformationScreen extends StatelessWidget {
  const InformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      alignment: Alignment.center,
      child: Text(AppLocalizations.of(context)!.information),
    );
  }
}

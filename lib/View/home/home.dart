import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/l10n/app_localizations.dart';

import '../../Provider/LocaleProvider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var provider = Provider.of<LocaleProvider>(context, listen: false);
    provider.getLang(context);
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LocaleProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(AppLocalizations.of(context)!.hello),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${AppLocalizations.of(context)!.changeLanguage} :'),
                const SizedBox(
                  width: 20,
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    var x=Provider.of<LocaleProvider>(context, listen: false);
                    x.toggleLocale();
                  },
                  icon: const Icon(Icons.translate),
                  label: Text(provider.locale == const Locale('en') ? 'العربية' : 'English'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

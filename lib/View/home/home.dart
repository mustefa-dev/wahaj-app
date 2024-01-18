import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Controller/LocaleProvider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LocaleProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
        title: Text("title".tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("hello".tr),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${"changeLanguage".tr} :"),
                const SizedBox(
                  width: 20,
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      Provider.of<LocaleProvider>(context, listen: false)
                          .changeLanguage(),
                  icon: const Icon(Icons.translate),
                  label: Text(provider.locale == const Locale('en')
                      ? 'العربية'
                      : 'English'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context, rootNavigator: true)
                        .pushNamed("/splash");
                  },
                  icon: const Icon(Icons.login),
                  label: const Text("العودة"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

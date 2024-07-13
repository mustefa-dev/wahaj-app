import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:permission_handler/permission_handler.dart';


Future requestCameraPermissions() async => await Permission.camera.request();

Future requestStoragePermissions() async => await Permission.storage.request();

Future isLocationPermissionsGrand() async => (await Permission.location.isGranted || await Permission.locationWhenInUse.isGranted || await Permission.locationAlways.isGranted);

Future requestLocationPermissions() async => await Permission.location.request();

Future isNotificationPermissionsGrand() async => await Permission.notification.isGranted;

Future requestNotificationPermissions() async {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  await messaging
      .setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  await messaging.requestPermission(
    alert: true,
    announcement: true,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

}

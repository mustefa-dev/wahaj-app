import 'package:permission_handler/permission_handler.dart';


Future requestCameraPermissions() async => await Permission.camera.request();

Future requestStoragePermissions() async => await Permission.storage.request();

Future requestLocationPermissions() async => await Permission.location.request();

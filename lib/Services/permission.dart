import 'package:permission_handler/permission_handler.dart';

Future<void> requestCameraPermissions() async {
  await Permission.camera.request();
}


Future requestStoragePermissions() async {
  return await Permission.storage.request();
}

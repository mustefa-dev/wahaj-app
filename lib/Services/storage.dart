import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

Future<void> requestPermissions() async {
  await Permission.storage.request();
}

Future<String> getSaveDirectory() async {
  String path = (await _getSavedDir())!;
  final savedDir = Directory(path);
  if (!savedDir.existsSync()) {
    await savedDir.create();
  }
  return path;
}

Future<String?> _getSavedDir() async {
  String? externalStorageDirPath;
  externalStorageDirPath =
      (await getApplicationDocumentsDirectory()).absolute.path;

  return externalStorageDirPath;
}

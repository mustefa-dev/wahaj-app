import 'dart:io';
import 'package:path_provider/path_provider.dart';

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
  externalStorageDirPath = Platform.isAndroid ? (await getExternalStorageDirectory())!.absolute.path :
      (await getApplicationDocumentsDirectory()).absolute.path;
  return externalStorageDirPath;
}

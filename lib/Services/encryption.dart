import 'dart:developer';
import 'dart:io';
import 'package:encrypt/encrypt.dart';
import 'package:wahaj/Utils/secrets.dart';

class CryptoHelper {

  Future<void> encrypt(String path) async {
    final encryptionKey = Key.fromUtf8(Secrets.KEY);
    print(encryptionKey);

    final encryptionIv = IV.fromUtf8(Secrets.IV);
    final encrypter = Encrypter(AES(encryptionKey));

    File inputFile = File(path);
    File outputFile = File(path);

    bool inputFileExists = await inputFile.exists();

    if (!inputFileExists) {
      throw Exception("Input file not found.");
    }

    log('Start loading file');
    final fileContents = await inputFile.readAsBytes();

    log('Start encrypting file');

    final encryptedData = encrypter.encryptBytes(fileContents, iv: encryptionIv);

    log('File Successfully Encrypted!');

    await outputFile.writeAsBytes(encryptedData.bytes);
  }

  Future<void> decrypt(
      {required String inputPath,
        required String outputPath}) async {
    final encryptionKey = Key.fromUtf8(Secrets.KEY);
    final encryptionIv = IV.fromUtf8(Secrets.IV);
    final encrypter = Encrypter(
        AES(encryptionKey, mode: AESMode.cbc));

    File inputFile = File(inputPath);
    File outputFile = File(outputPath);

    bool outputFileExists = await outputFile.exists();
    bool inputFileExists = await inputFile.exists();

    if (!outputFileExists) {
      await outputFile.create();
    }

    if (!inputFileExists) {
      throw Exception("Input file not found.");
    }

    log('Start loading file');
    final fileContents = await inputFile.readAsBytes();
    // final decoded = base64.encode(_fileContents);

    log('Start decrypting file');

    final decrypted = encrypter.decryptBytes(Encrypted(fileContents), iv: encryptionIv);

    log('File Successfully Decrypted!');

    await outputFile.writeAsBytes(decrypted);
  }
}

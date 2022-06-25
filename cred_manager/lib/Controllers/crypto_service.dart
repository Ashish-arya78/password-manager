import 'package:encrypt/encrypt.dart';

class CryptoService {
  static CryptoService? _service;

  static CryptoService get sharedRef {
    _service ??= CryptoService();
    return _service!;
  }

  final iv = IV.fromLength(16);
  // final secret = AES(Key.fromUtf8('my 32 length key................'));
  final secret = AES(Key.fromUtf8('KING@95#REK@66&wan@64*gau@91!IT%'));
  String encrypt(String value) {
    final encrypter = Encrypter(secret);
    return encrypter.encrypt(value, iv: iv).base64;
  }

  String decrypt(String value) {
    final encrypter = Encrypter(secret);
    return encrypter.decrypt64(value, iv: iv);
  }
}

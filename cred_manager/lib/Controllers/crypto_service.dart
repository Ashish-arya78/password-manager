import 'dart:convert';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CryptoService {
  static CryptoService? _service;

  static CryptoService get sharedRef {
    _service ??= CryptoService();
    return _service!;
  }

  var commoniv = IV.fromLength(16);
  var secret = AES(Key.fromUtf8('my 32 length key................'));

  CryptoService() {
    setIV();
  }

  setKey(String key) {
    secret = AES(Key.fromUtf8(key));
  }

  setIV() async {
    var iv = await getStoredIV();
    if (iv == null) {
      iv = IV.fromSecureRandom(16); // Generate a new IV if not stored
      await storeIV(iv.bytes); // Store the new IV
    }
    commoniv = iv;
  }

  /// Store IV in SharedPreferences
  Future<void> storeIV(Uint8List ivBytes) async {
    final prefs = await SharedPreferences.getInstance();
    final ivBase64 = base64Encode(ivBytes);
    await prefs.setString('encryption_iv', ivBase64);
  }

  /// Retrieve IV from SharedPreferences
  Future<IV?> getStoredIV() async {
    final prefs = await SharedPreferences.getInstance();
    final ivBase64 = prefs.getString('encryption_iv');
    if (ivBase64 == null) return null;
    return IV(Uint8List.fromList(base64Decode(ivBase64)));
  }

  String encrypt(String value) {
    final encrypter = Encrypter(secret);
    return encrypter.encrypt(value, iv: commoniv).base64;
  }

  String decrypt(String value) {
    try {
      final encrypter = Encrypter(secret);
      return encrypter.decrypt64(value, iv: commoniv);
    } catch (_) {
      return value;
    }
  }
}

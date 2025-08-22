import 'package:cred_manager/Controllers/crypto_service.dart';
import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/Controllers/account_controller.dart';
import 'package:cred_manager/Pages/account_details_page.dart';
import 'package:cred_manager/Pages/add_account_page.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthenticationPage extends StatelessWidget {
  final _auth = LocalAuthentication();

  @override
  Widget build(BuildContext context) {
    authenticateUser();
    return body(context);
  }

  Widget body(BuildContext context) {
    return Container(
      color: Get.theme.scaffoldBackgroundColor,
      child: SpinKitThreeBounce(
        color: Get.theme.primaryColor,
        size: 50.0,
      ),
    );
  }

  void authenticateUser() async {
    // try {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString('encryptionKey') ?? '';
    if (key == '') {
      Get.offNamed('/setkey');
    } else {
      CryptoService.sharedRef.setKey(key);
      Get.offNamed('/home');
    }
    //   bool canCheckBiometrics = await _auth.canCheckBiometrics;
    //   if (canCheckBiometrics) {
    //     var result =
    //         await _auth.authenticate(localizedReason: 'Authenticate to access');
    //     if (!result) {
    //       Get.snackbar('Error', 'Try Again');
    //       authenticateUser();
    //     } else {
    //       Get.offNamed('/home');
    //     }
    //   } else {

    //   }
    // } on PlatformException {
    //   Get.offNamed('/home');
    // }
  }
}

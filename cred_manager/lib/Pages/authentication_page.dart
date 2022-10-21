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

class AuthenticationPage extends StatelessWidget {
  final _auth = LocalAuthentication();

  @override
  Widget build(BuildContext context) {
    authenticateUser();
    return body(context);
  }

  Widget body(BuildContext context) {
    return Container(
      color: Get.theme.backgroundColor,
      child: SpinKitThreeBounce(
        color: Get.theme.primaryColor,
        size: 50.0,
      ),
    );
  }

  void authenticateUser() async {
    try {
      bool canCheckBiometrics = await _auth.canCheckBiometrics;
      if (canCheckBiometrics) {
        var result =
            await _auth.authenticate(localizedReason: 'Authenticate to access');
        if (!result) {
          Get.snackbar('Error', 'Try Again');
          authenticateUser();
        } else {
          Get.offNamed('/home');
        }
      }
    } on PlatformException catch (e) {
      Get.offNamed('/home');
    }
  }
}

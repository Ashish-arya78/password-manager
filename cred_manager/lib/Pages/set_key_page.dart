import 'package:cred_manager/Controllers/crypto_service.dart';
import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/Controllers/account_controller.dart';
import 'package:cred_manager/Pages/account_details_page.dart';
import 'package:cred_manager/Pages/add_account_page.dart';
import 'package:cred_manager/Widgets/custom_button_widget.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SetKeyPage extends StatefulWidget {
  const SetKeyPage({Key? key}) : super(key: key);
  @override
  SetKeyPageState createState() => SetKeyPageState();
}

class SetKeyPageState extends State<SetKeyPage> {
  final _formKey = GlobalKey<FormState>();
  var enckey = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Set Encryption Key'),
      ),
      body: body(context),
    );
  }

  Widget body(BuildContext context) {
    return Container(
      color: Get.theme.scaffoldBackgroundColor,
      child: Center(
        child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                TextFormField(
                  key: const ValueKey('accountTextField'),
                  initialValue: '',
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.key),
                    hintText: 'Encryption Key',
                  ),
                  keyboardType: TextInputType.url,
                  validator: (val) {
                    if (val != null) {
                      if (val?.length == 32)
                        return null;
                      else
                        return 'Key Must be 32 characters';
                    }

                    return 'Please enter key';
                  },
                  onChanged: (val) {
                    enckey = val;
                  },
                  onFieldSubmitted: (_) =>
                      FocusScope.of(Get.context!).nextFocus(),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Expanded(
                    child: CustomButtonWidget(
                      'Save',
                      onClicked: () async {
                        if (_formKey.currentState!.validate()) {
                          final prefs = await SharedPreferences.getInstance();
                          prefs.setString('encryptionKey', enckey);
                          CryptoService.sharedRef.setKey(enckey);
                          Get.offNamed('/home');
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            )),
      ),
    );
  }
}

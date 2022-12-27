import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/Widgets/custom_button_widget.dart';
import 'package:cred_manager/Widgets/custom_outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

class AddAccountPage extends StatefulWidget {
  const AddAccountPage(this.model, {Key? key}) : super(key: key);
  final AccountModel model;
  @override
  AddAccountState createState() => AddAccountState();
}

class AddAccountState extends State<AddAccountPage> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Account'),
      ),
      body: _form(),
    );
  }

  Widget _form() {
    int index = 0;
    return Obx(
      () => Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: <Widget>[
                    Card(
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          TextFormField(
                            key: const ValueKey('accountTextField'),
                            initialValue: widget.model.account,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.account_balance),
                              hintText: 'Account',
                            ),
                            keyboardType: TextInputType.url,
                            validator: (val) {
                              if (val != null) return null;
                              return 'Please enter account';
                            },
                            onChanged: (val) {
                              widget.model.account = val;
                            },
                            onFieldSubmitted: (_) =>
                                FocusScope.of(Get.context!).nextFocus(),
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 10.0),
                          TextFormField(
                            key: const ValueKey('categoryTextField'),
                            initialValue: widget.model.category,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.category),
                              hintText: 'Category',
                            ),
                            keyboardType: TextInputType.url,
                            validator: (val) {
                              if (val != null) return null;
                              return 'Please enter category';
                            },
                            onChanged: (val) {
                              widget.model.category = val;
                            },
                            onFieldSubmitted: (_) =>
                                FocusScope.of(Get.context!).nextFocus(),
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 10.0),
                          TextFormField(
                            key: const ValueKey('usernameTextField'),
                            initialValue: widget.model.username,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.account_circle),
                              hintText: 'Username',
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (val) {
                              if (val != null) return null;
                              return 'Please enter username';
                            },
                            onChanged: (val) {
                              widget.model.username = val;
                            },
                            onFieldSubmitted: (_) =>
                                FocusScope.of(Get.context!).nextFocus(),
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 10.0),
                          ClipRRect(
                            borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(10)),
                            child: TextFormField(
                              key: ValueKey('passwordTextFormField'),
                              initialValue: widget.model.clearPassword,
                              decoration: InputDecoration(
                                hintText: 'Password',
                                prefixIcon: new Icon(Icons.lock_rounded),
                              ),
                              validator: (val) {
                                if (val != null) return null;
                                return 'Please enter your password';
                              },
                              onChanged: (val) {
                                widget.model.clearPassword = val;
                              },
                              onFieldSubmitted: (_) =>
                                  FocusScope.of(Get.context!).nextFocus(),
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                        ],
                      ),
                    ),
                    for (var item in widget.model.extraInfo)
                      _extraInfoItem(item, index++),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: CustomOutLinedButtonWidget(
                        'Add Info',
                        onClicked: () {
                          setState(() {
                            widget.model.addNewInfo();
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomButtonWidget(
                        'Save',
                        onClicked: () {
                          saveAccount();
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          )),
    );
  }

  Widget _extraInfoItem(ExtraInfoModel info, int index) {
    var ukey = info.key;
    ukey += info.value;
    ukey += index.toString();
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 5.0),
          child: Card(
            key: Key(ukey),
            child: Column(
              children: [
                TextFormField(
                  initialValue: info.key,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.vpn_key),
                    hintText: 'Key',
                  ),
                  keyboardType: TextInputType.url,
                  validator: (val) {
                    if (val != null) return null;
                    return 'Please enter Key';
                  },
                  onChanged: (val) {
                    info.key = val;
                  },
                  onFieldSubmitted: (_) =>
                      FocusScope.of(Get.context!).nextFocus(),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 10.0),
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(bottom: Radius.circular(10)),
                  child: TextFormField(
                    initialValue: info.clearValue,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.web_asset),
                      hintText: 'Value',
                    ),
                    validator: (val) {
                      if (val != null) return null;
                      return 'Please enter value';
                    },
                    onChanged: (val) {
                      info.clearValue = val;
                    },
                    onFieldSubmitted: (_) =>
                        FocusScope.of(Get.context!).nextFocus(),
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: IconButton(
            icon: Icon(
              Icons.remove_circle,
              color: Get.theme.errorColor,
              size: 30,
            ),
            onPressed: () {
              setState(() {
                widget.model.removeInfo(index);
              });
            },
          ),
        ),
      ],
    );
  }

  void saveAccount() async {
    try {
      Get.dialog(
          SpinKitThreeBounce(
            color: Get.theme.primaryColor,
            size: 50.0,
          ),
          barrierDismissible: false);
      if (_formKey.currentState!.validate()) {
        await widget.model.save();
        Get.back();
      }
    } catch (ex) {
      print(ex);
    } finally {
      Get.back();
    }
  }
}

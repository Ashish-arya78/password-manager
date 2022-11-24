import 'package:cred_manager/Controllers/account_controller.dart';
import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/Pages/add_account_page.dart';
import 'package:cred_manager/Widgets/custom_text_edit_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AccountDetailsPage extends StatelessWidget {
  AccountDetailsPage(this.index, {Key? key}) : super(key: key);
  final AccountController accountController = Get.put(AccountController());

  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(accountController.accounts[index].account),
        actions: _actionItems(context),
      ),
      body: Obx(() => _body()),
    );
  }

  List<Widget> _actionItems(BuildContext context) {
    var buttons = <Widget>[];
    buttons.add(Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: GestureDetector(
        onTap: () => {
          Get.to(() => AddAccountPage(accountController.accounts[index])),
        },
        child: const Icon(Icons.edit),
      ),
    ));
    buttons.add(Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: GestureDetector(
        onTap: () => {_deleteAccount()},
        child: const Icon(Icons.delete),
      ),
    ));
    return buttons;
  }

  void _deleteAccount() async {
    await accountController.accounts[index].delete();
    Get.back();
  }

  Widget _body() {
    if (accountController.accounts.length > index) {
      var i = 0;
      var model = accountController.accounts[index];
      return ListView(
        children: <Widget>[
          CustomTextEditWidget(
            fieldKey: const ValueKey('usernameTextField'),
            fieldName: 'UserName',
            fieldValue: model.username,
            isEditable: false,
            isSecure: false,
            hideDelete: true,
            onChanged: (val) {},
          ),
          CustomTextEditWidget(
            fieldKey: const ValueKey('passwordTextFormField'),
            fieldName: 'Password',
            fieldValue: model.clearPassword,
            isEditable: false,
            isSecure: true,
            hideDelete: true,
            onChanged: (val) {},
          ),
          for (var item in model.extraInfo) _extraInfoItem(item, i++),
        ],
      );
    }
    return Container();
  }

  Widget _extraInfoItem(ExtraInfoModel info, int index) {
    var ukey = info.key;
    ukey += info.value;
    ukey += index.toString();
    return CustomTextEditWidget(
      fieldKey: ValueKey(ukey),
      fieldName: info.key,
      fieldValue: info.clearValue,
      isEditable: false,
      isSecure: true,
      hideDelete: true,
      onChanged: (val) {
        info.value = val;
      },
    );
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }
}

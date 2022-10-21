import 'package:cred_manager/Controllers/account_controller.dart';
import 'package:cred_manager/Pages/add_account_page.dart';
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
      return ListView(
        children: <Widget>[
          Card(
              child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  accountController.accounts[index].account,
                  style: Get.theme.textTheme.headline3,
                ),
                const SizedBox(height: 8),
                InkWell(
                    onTap: () =>
                        {copyText(accountController.accounts[index].username)},
                    child: Text(
                      accountController.accounts[index].username,
                      style: Get.theme.textTheme.headline4,
                    )),
                const SizedBox(height: 8),
                InkWell(
                    onTap: () => {
                          copyText(
                              accountController.accounts[index].clearPassword)
                        },
                    child: Text(
                      accountController.accounts[index].clearPassword,
                      style: Get.theme.textTheme.headline5,
                    )),
              ],
            ),
          )),
          for (var item in accountController.accounts[index].extraInfo)
            Card(
              child: InkWell(
                  onTap: () => {copyText(item.clearValue)},
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      '${item.key} : ${item.clearValue}',
                      style: Get.theme.textTheme.headline4,
                    ),
                  )),
            ),
        ],
      );
    }
    return Container();
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }
}

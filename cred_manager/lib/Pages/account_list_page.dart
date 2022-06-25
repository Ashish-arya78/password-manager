import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/Controllers/account_controller.dart';
import 'package:cred_manager/Pages/account_details_page.dart';
import 'package:cred_manager/Pages/add_account_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AccountListPage extends StatelessWidget {
  // scroll controller for list view of members
  final accountController = Get.put(AccountController());
  final _scrollController = ScrollController();
  final TextEditingController _controller = TextEditingController();
  final RxString searchText = ''.obs;
  // final FirebaseMessaging _firebaseMessaging = FirebaseMessaging();

  @override
  Widget build(BuildContext context) {
    return body(context);
  }

  Widget body(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Accounts'),
        actions: _addIcon(context),
      ),
      body: _circlesMembersList(context),
    );
  }

  List<Widget> _addIcon(BuildContext context) {
    var buttons = <Widget>[];
    buttons.add(Padding(
      padding: EdgeInsets.only(right: 20.0),
      child: GestureDetector(
        onTap: () => {
          Get.to(() => AddAccountPage(AccountModel())),
        },
        child: Icon(Icons.add),
      ),
    ));
    return buttons;
  }

  Widget _circlesMembersList(BuildContext context) {
    return Column(
      children: [
        searchBar(),
        Expanded(
          child: Obx(() => ListView(
                controller: _scrollController,
                children: accountItems(),
              )),
        ),
      ],
    );
  }

  List<Widget> accountItems() {
    var accounts = accountController.accounts.where((element) =>
        element.account.toLowerCase().contains(searchText.toLowerCase()));
    var items = <Widget>[];
    for (var account in accounts) {
      items.add(_memberItemWidget(account));
    }
    return items;
  }

  Widget searchBar() {
    return TextField(
      controller: _controller,
      style:
          Get.theme.textTheme.headline5!.copyWith(color: Get.theme.accentColor),
      decoration: new InputDecoration(
        prefixIcon: new Icon(Icons.search),
        hintText: "Search...",
      ),
      onChanged: (value) => {searchText.value = value},
    );
  }

  Widget _memberItemWidget(AccountModel accountModel) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: InkWell(
        onTap: () => {
          Get.to(() => AccountDetailsPage(
              accountController.accounts.indexOf(accountModel)))
        },
        child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    accountModel.account,
                    style: Get.theme.textTheme.headline3,
                  ),
                  SizedBox(height: 8),
                  InkWell(
                      onTap: () => {copyText(accountModel.username)},
                      child: Text(
                        accountModel.username,
                        maxLines: 1,
                        style: Get.theme.textTheme.headline4,
                      )),
                  SizedBox(height: 8),
                  InkWell(
                      onTap: () => {copyText(accountModel.clearPassword)},
                      child: Text(
                        accountModel.clearPassword,
                        maxLines: 1,
                        style: Get.theme.textTheme.headline5,
                      )),
                ],
              ),
            )),
      ),
    );
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }
}

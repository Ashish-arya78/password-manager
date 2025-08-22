import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/Controllers/account_controller.dart';
import 'package:cred_manager/Pages/account_details_page.dart';
import 'package:cred_manager/Pages/add_account_page.dart';
import 'package:cred_manager/Widgets/account_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AccountListPage extends StatelessWidget {
  // scroll controller for list view of members
  final accountController = Get.put(AccountController());
  final _scrollController = ScrollController();
  final TextEditingController _controller = TextEditingController();
  final RxString searchText = ''.obs;

  AccountListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return body(context);
  }

  Widget body(BuildContext context) {
    return Container(
      color: Get.theme.scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: Scaffold(
        appBar: AppBar(
            toolbarHeight: 40,
            leading: Container(
              decoration: BoxDecoration(
                color: Get.theme.canvasColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.menu_open),
            ),
            actions: const [
              Image(
                image: AssetImage('images/man.png'),
              ),
            ]),
        body: _circlesMembersList(context),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => AddAccountPage(AccountModel()));
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _circlesMembersList(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        searchBar(),
        const SizedBox(height: 10),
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
      scrollPadding: EdgeInsets.zero,
      style: Get.theme.textTheme.headlineSmall!,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search),
        hintText: "Search...",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
        filled: true,
        fillColor: Get.theme.canvasColor,
      ),
      onChanged: (value) => {searchText.value = value},
    );
  }

  Widget _memberItemWidget(AccountModel accountModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: InkWell(
        onTap: () => {
          Get.to(() => AccountDetailsPage(
              accountController.accounts.indexOf(accountModel)))
        },
        child: AccountCardWidget(accountModel),
      ),
    );
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }
}

import 'package:cred_manager/Helper/icon_helper.dart';
import 'package:cred_manager/Models/account_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AccountCardWidget extends StatelessWidget {
  AccountModel accountModel;

  AccountCardWidget(this.accountModel) {}

  @override
  Widget build(BuildContext context) {
    return Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image(
                image: IconHelper.sharedRef.getWebsiteIcon(
                  accountModel.account,
                  accountModel.category,
                ),
                width: 45,
                height: 45,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      accountModel.account,
                      style: Get.theme.textTheme.headline5,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      accountModel.username,
                      maxLines: 1,
                      softWrap: true,
                      style: Get.theme.textTheme.subtitle1,
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
              InkWell(
                  onTap: () => {copyText(accountModel.clearPassword)},
                  child: Container(
                    decoration: BoxDecoration(
                      color: Get.theme.canvasColor,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8.0),
                    child: const Icon(Icons.copy),
                  )),
            ],
          ),
        ));
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }
}

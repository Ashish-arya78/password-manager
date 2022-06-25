import 'package:cred_manager/Models/account_model.dart';
import 'package:cred_manager/theme.dart';
import 'package:get/get.dart';

class AccountController extends GetxController {
  final RxList<AccountModel> accounts = <AccountModel>[].obs;
  final Rx<AccountModel> selectedModel = AccountModel().obs;
  @override
  void onInit() async {
    AccountModel.accountCollectionStream.listen((data) {
      accounts.assignAll(data);
    });
    super.onInit();
  }
}

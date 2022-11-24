import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cred_manager/Controllers/crypto_service.dart';
import 'package:cred_manager/Models/base_mode.dart';

class AccountModel extends BaseModel {
  AccountModel({
    String? documentUid,
    Map? data,
  }) : super(documentUid: documentUid, data: data) {
    collectionPath = 'Accounts';
  }

  static const String _collectionPath = 'Accounts';

  String get account => attributes['Account'] ?? '';
  set account(String account) => attributes['Account'] = account;

  String get category => attributes['Category'] ?? '';
  set category(String category) => attributes['Category'] = category;

  String get username => attributes['Username'] ?? '';
  set username(String username) => attributes['Username'] = username;

  String get password => attributes['Password'] ?? '';
  set password(String password) => attributes['Password'] = password;

  String get clearPassword {
    if (password != '') {
      return CryptoService.sharedRef.decrypt(password);
    }
    return '';
  }

  set clearPassword(String value) {
    password = CryptoService.sharedRef.encrypt(value);
  }

  List<ExtraInfoModel> get extraInfo => (attributes['ExtraInfo'] ?? [])
      .map<ExtraInfoModel>((item) => ExtraInfoModel(item))
      .toList();
  set extraInfo(List<ExtraInfoModel> extraInfo) =>
      attributes['ExtraInfo'] = extraInfo;

  void addNewInfo() {
    if (attributes['ExtraInfo'] == null) {
      attributes['ExtraInfo'] = [];
    }
    List l = attributes['ExtraInfo'];
    l.add({'key': '', 'value': ''});
  }

  void removeInfo(int indexToRemove) {
    List l = attributes['ExtraInfo'];
    l.removeAt(indexToRemove);
  }

  static Stream<List<AccountModel>> get accountCollectionStream {
    return BaseModel.firestoreInstance
        .collection(_collectionPath)
        .snapshots()
        .map(
          (list) => list.docs
              .map(
                (QueryDocumentSnapshot doc) => AccountModel(
                  documentUid: doc.id,
                  data: doc.data() as Map,
                ),
              )
              .toList(),
        );
  }
}

class ExtraInfoModel {
  Map attributes;
  ExtraInfoModel(this.attributes);

  String get key => attributes['key'];
  set key(String key) => attributes['key'] = key;

  String get value => attributes['value'];
  set value(String value) => attributes['value'] = value;

  String get clearValue {
    if (value != '') {
      return CryptoService.sharedRef.decrypt(value);
    }
    return '';
  }

  set clearValue(String val) {
    value = CryptoService.sharedRef.encrypt(val);
  }
}

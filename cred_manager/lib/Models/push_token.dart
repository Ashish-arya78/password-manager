import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cred_manager/Models/base_mode.dart';

class PushDeviceModel extends BaseModel {
  PushDeviceModel({
    String? documentUid,
    Map? data,
  }) : super(documentUid: documentUid, data: data) {
    collectionPath = 'Tokens';
  }

  static const String _collectionPath = 'Tokens';

  String get token => attributes['FCMTOken'];
  set token(String token) => attributes['FCMTOken'] = token;

  String get deviceName => attributes['DeviceName'];
  set deviceName(String deviceName) => attributes['DeviceName'] = deviceName;

  static Future<List<PushDeviceModel>> getAllPushTokens() async {
    var querySnap =
        await BaseModel.firestoreInstance.collection('$_collectionPath').get();
    return querySnap.docs
        .map((QueryDocumentSnapshot doc) => PushDeviceModel(
              documentUid: doc.id,
              data: doc.data() as Map,
            ))
        .toList();
  }
}

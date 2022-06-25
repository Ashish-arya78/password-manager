import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class BaseModel {
  String? _documentUid;
  String collectionPath = '';
  final RxMap _internalData = {}.obs;

  String get documentPath {
    return '$collectionPath/$_documentUid';
  }

  BaseModel({
    String? documentUid,
    Map? data,
  }) {
    assert(firestoreInstance != null,
        'ReactiveRecord firestoreInstance has not been set');

    _documentUid = documentUid;
    _internalData.assignAll(data ?? {});
  }

  /// required to be set before this class can be used
  static FirebaseFirestore? _firestoreInstance;

  static FirebaseFirestore get firestoreInstance {
    return _firestoreInstance!;
  }

  static void setFirebaseFirestoreInstance(FirebaseFirestore instance) {
    _firestoreInstance ??= instance;
  }

  DocumentReference get documentReference {
    return firestoreInstance.doc(documentPath);
  }

  Map get attributes =>
      _internalData; // used by getters and setters in the extended class
  String? get uid => _documentUid;

  /// saves the current state of the object to the database using a merge (no fields are lost)
  /// if not docId exists, one is created
  Future<void> save({String? uid}) async {
    assert(collectionPath != null,
        'ReactiveRecord _collectionPath has not been set in save');

    if (uid != null) _documentUid = uid;

    DocumentReference document;
    // if we don't have a _documentUid we create a new document
    if (_documentUid == null) {
      document = firestoreInstance.collection(collectionPath).doc();
      _documentUid = document.id;
    } else {
      document = firestoreInstance.doc(documentPath);
    }

    print('ReactiveRecord about to save $documentPath');
    return document.set(
        Map<String, dynamic>.from(_internalData), SetOptions(merge: true));
  }

  /// loads the document, only needed if this is a freshly created object
  /// if the object was created while loading from a stream (and data has been passed in) then
  /// it is not necessary to call load
  Future<bool> load() async {
    print('ReactiveRecord about to load $documentPath');

    var doc = await firestoreInstance.doc(documentPath).get();
    if (doc.exists) {
      var mergedMap = {..._internalData, ...?doc.data()};
      _internalData.assignAll(mergedMap);
      return true;
    } else {
      print('ReactiveRecord load Firebase doc $documentPath does not exist');
      return false;
    }
  }

  /// Saves an individual attribute. If this document is being streamed this update will be pushed to the stream
  Future<void> saveAttribute(String attribute, dynamic value) async {
    _internalData[attribute] = value;
    return firestoreInstance.doc(documentPath).update({attribute: value});
  }

  /// Deletes an individual attribute from memory and also from the database
  Future<void> deleteAttribute(String attribute) {
    assert(attribute != null,
        'ReactiveRecord attribute cannot be null in deleteAttribute');
    _internalData.remove(attribute);
    return firestoreInstance
        .doc(documentPath)
        .update({attribute: FieldValue.delete()});
  }

  /// Deletes this object from the database, but leaves it in memory
  Future<void> delete() {
    return firestoreInstance.doc(documentPath).delete();
  }

  @override
  String toString() {
    return _internalData.toString();
  }
}

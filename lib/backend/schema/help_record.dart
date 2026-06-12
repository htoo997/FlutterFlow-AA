import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HelpRecord extends FirestoreRecord {
  HelpRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "HelpList" field.
  List<HelpModelStruct>? _helpList;
  List<HelpModelStruct> get helpList => _helpList ?? const [];
  bool hasHelpList() => _helpList != null;

  void _initializeFields() {
    _helpList = getStructList(
      snapshotData['HelpList'],
      HelpModelStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('help');

  static Stream<HelpRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HelpRecord.fromSnapshot(s));

  static Future<HelpRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HelpRecord.fromSnapshot(s));

  static HelpRecord fromSnapshot(DocumentSnapshot snapshot) => HelpRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HelpRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HelpRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HelpRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HelpRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHelpRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class HelpRecordDocumentEquality implements Equality<HelpRecord> {
  const HelpRecordDocumentEquality();

  @override
  bool equals(HelpRecord? e1, HelpRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.helpList, e2?.helpList);
  }

  @override
  int hash(HelpRecord? e) => const ListEquality().hash([e?.helpList]);

  @override
  bool isValidKey(Object? o) => o is HelpRecord;
}

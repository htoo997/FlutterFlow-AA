import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NationalitiesRecord extends FirestoreRecord {
  NationalitiesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "isTopNationality" field.
  int? _isTopNationality;
  int get isTopNationality => _isTopNationality ?? 0;
  bool hasIsTopNationality() => _isTopNationality != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _isTopNationality = castToType<int>(snapshotData['isTopNationality']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('nationalities');

  static Stream<NationalitiesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NationalitiesRecord.fromSnapshot(s));

  static Future<NationalitiesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NationalitiesRecord.fromSnapshot(s));

  static NationalitiesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NationalitiesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NationalitiesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NationalitiesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NationalitiesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NationalitiesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNationalitiesRecordData({
  String? title,
  int? isTopNationality,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'isTopNationality': isTopNationality,
    }.withoutNulls,
  );

  return firestoreData;
}

class NationalitiesRecordDocumentEquality
    implements Equality<NationalitiesRecord> {
  const NationalitiesRecordDocumentEquality();

  @override
  bool equals(NationalitiesRecord? e1, NationalitiesRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.isTopNationality == e2?.isTopNationality;
  }

  @override
  int hash(NationalitiesRecord? e) =>
      const ListEquality().hash([e?.title, e?.isTopNationality]);

  @override
  bool isValidKey(Object? o) => o is NationalitiesRecord;
}

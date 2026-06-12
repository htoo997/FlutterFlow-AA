import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TypesOfInsuranceRecord extends FirestoreRecord {
  TypesOfInsuranceRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('types_of_insurance');

  static Stream<TypesOfInsuranceRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TypesOfInsuranceRecord.fromSnapshot(s));

  static Future<TypesOfInsuranceRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => TypesOfInsuranceRecord.fromSnapshot(s));

  static TypesOfInsuranceRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TypesOfInsuranceRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TypesOfInsuranceRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TypesOfInsuranceRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TypesOfInsuranceRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TypesOfInsuranceRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTypesOfInsuranceRecordData({
  String? title,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
    }.withoutNulls,
  );

  return firestoreData;
}

class TypesOfInsuranceRecordDocumentEquality
    implements Equality<TypesOfInsuranceRecord> {
  const TypesOfInsuranceRecordDocumentEquality();

  @override
  bool equals(TypesOfInsuranceRecord? e1, TypesOfInsuranceRecord? e2) {
    return e1?.title == e2?.title;
  }

  @override
  int hash(TypesOfInsuranceRecord? e) => const ListEquality().hash([e?.title]);

  @override
  bool isValidKey(Object? o) => o is TypesOfInsuranceRecord;
}

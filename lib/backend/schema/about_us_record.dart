import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AboutUsRecord extends FirestoreRecord {
  AboutUsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _content = snapshotData['content'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('about_us');

  static Stream<AboutUsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AboutUsRecord.fromSnapshot(s));

  static Future<AboutUsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AboutUsRecord.fromSnapshot(s));

  static AboutUsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AboutUsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AboutUsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AboutUsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AboutUsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AboutUsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAboutUsRecordData({
  String? title,
  String? content,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'content': content,
    }.withoutNulls,
  );

  return firestoreData;
}

class AboutUsRecordDocumentEquality implements Equality<AboutUsRecord> {
  const AboutUsRecordDocumentEquality();

  @override
  bool equals(AboutUsRecord? e1, AboutUsRecord? e2) {
    return e1?.title == e2?.title && e1?.content == e2?.content;
  }

  @override
  int hash(AboutUsRecord? e) =>
      const ListEquality().hash([e?.title, e?.content]);

  @override
  bool isValidKey(Object? o) => o is AboutUsRecord;
}

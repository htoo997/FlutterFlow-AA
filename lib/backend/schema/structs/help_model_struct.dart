// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class HelpModelStruct extends FFFirebaseStruct {
  HelpModelStruct({
    String? title,
    String? description,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _title = title,
        _description = description,
        super(firestoreUtilData);

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  static HelpModelStruct fromMap(Map<String, dynamic> data) => HelpModelStruct(
        title: data['title'] as String?,
        description: data['description'] as String?,
      );

  static HelpModelStruct? maybeFromMap(dynamic data) => data is Map
      ? HelpModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'description': _description,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
      }.withoutNulls;

  static HelpModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      HelpModelStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'HelpModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is HelpModelStruct &&
        title == other.title &&
        description == other.description;
  }

  @override
  int get hashCode => const ListEquality().hash([title, description]);
}

HelpModelStruct createHelpModelStruct({
  String? title,
  String? description,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    HelpModelStruct(
      title: title,
      description: description,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

HelpModelStruct? updateHelpModelStruct(
  HelpModelStruct? helpModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    helpModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addHelpModelStructData(
  Map<String, dynamic> firestoreData,
  HelpModelStruct? helpModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (helpModel == null) {
    return;
  }
  if (helpModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && helpModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final helpModelData = getHelpModelFirestoreData(helpModel, forFieldValue);
  final nestedData = helpModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = helpModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getHelpModelFirestoreData(
  HelpModelStruct? helpModel, [
  bool forFieldValue = false,
]) {
  if (helpModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(helpModel.toMap());

  // Add any Firestore field values
  mapToFirestore(helpModel.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getHelpModelListFirestoreData(
  List<HelpModelStruct>? helpModels,
) =>
    helpModels?.map((e) => getHelpModelFirestoreData(e, true)).toList() ?? [];

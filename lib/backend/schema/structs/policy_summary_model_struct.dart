// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PolicySummaryModelStruct extends FFFirebaseStruct {
  PolicySummaryModelStruct({
    int? numberOfAccoutOpen,
    int? numebrOfAccountExpired,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _numberOfAccoutOpen = numberOfAccoutOpen,
        _numebrOfAccountExpired = numebrOfAccountExpired,
        super(firestoreUtilData);

  // "NumberOfAccoutOpen" field.
  int? _numberOfAccoutOpen;
  int get numberOfAccoutOpen => _numberOfAccoutOpen ?? 0;
  set numberOfAccoutOpen(int? val) => _numberOfAccoutOpen = val;

  void incrementNumberOfAccoutOpen(int amount) =>
      numberOfAccoutOpen = numberOfAccoutOpen + amount;

  bool hasNumberOfAccoutOpen() => _numberOfAccoutOpen != null;

  // "NumebrOfAccountExpired" field.
  int? _numebrOfAccountExpired;
  int get numebrOfAccountExpired => _numebrOfAccountExpired ?? 0;
  set numebrOfAccountExpired(int? val) => _numebrOfAccountExpired = val;

  void incrementNumebrOfAccountExpired(int amount) =>
      numebrOfAccountExpired = numebrOfAccountExpired + amount;

  bool hasNumebrOfAccountExpired() => _numebrOfAccountExpired != null;

  static PolicySummaryModelStruct fromMap(Map<String, dynamic> data) =>
      PolicySummaryModelStruct(
        numberOfAccoutOpen: castToType<int>(data['NumberOfAccoutOpen']),
        numebrOfAccountExpired: castToType<int>(data['NumebrOfAccountExpired']),
      );

  static PolicySummaryModelStruct? maybeFromMap(dynamic data) => data is Map
      ? PolicySummaryModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'NumberOfAccoutOpen': _numberOfAccoutOpen,
        'NumebrOfAccountExpired': _numebrOfAccountExpired,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'NumberOfAccoutOpen': serializeParam(
          _numberOfAccoutOpen,
          ParamType.int,
        ),
        'NumebrOfAccountExpired': serializeParam(
          _numebrOfAccountExpired,
          ParamType.int,
        ),
      }.withoutNulls;

  static PolicySummaryModelStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      PolicySummaryModelStruct(
        numberOfAccoutOpen: deserializeParam(
          data['NumberOfAccoutOpen'],
          ParamType.int,
          false,
        ),
        numebrOfAccountExpired: deserializeParam(
          data['NumebrOfAccountExpired'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PolicySummaryModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PolicySummaryModelStruct &&
        numberOfAccoutOpen == other.numberOfAccoutOpen &&
        numebrOfAccountExpired == other.numebrOfAccountExpired;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([numberOfAccoutOpen, numebrOfAccountExpired]);
}

PolicySummaryModelStruct createPolicySummaryModelStruct({
  int? numberOfAccoutOpen,
  int? numebrOfAccountExpired,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PolicySummaryModelStruct(
      numberOfAccoutOpen: numberOfAccoutOpen,
      numebrOfAccountExpired: numebrOfAccountExpired,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PolicySummaryModelStruct? updatePolicySummaryModelStruct(
  PolicySummaryModelStruct? policySummaryModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    policySummaryModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPolicySummaryModelStructData(
  Map<String, dynamic> firestoreData,
  PolicySummaryModelStruct? policySummaryModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (policySummaryModel == null) {
    return;
  }
  if (policySummaryModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && policySummaryModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final policySummaryModelData =
      getPolicySummaryModelFirestoreData(policySummaryModel, forFieldValue);
  final nestedData =
      policySummaryModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      policySummaryModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPolicySummaryModelFirestoreData(
  PolicySummaryModelStruct? policySummaryModel, [
  bool forFieldValue = false,
]) {
  if (policySummaryModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(policySummaryModel.toMap());

  // Add any Firestore field values
  mapToFirestore(policySummaryModel.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPolicySummaryModelListFirestoreData(
  List<PolicySummaryModelStruct>? policySummaryModels,
) =>
    policySummaryModels
        ?.map((e) => getPolicySummaryModelFirestoreData(e, true))
        .toList() ??
    [];

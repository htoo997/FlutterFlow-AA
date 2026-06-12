// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ListStruct extends FFFirebaseStruct {
  ListStruct({
    String? id,
    String? notificationTitle,
    String? notificationText,
    String? userRefs,
    String? targetAudience,
    String? initialPageName,
    String? parameterData,
    int? numSent,
    String? status,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _notificationTitle = notificationTitle,
        _notificationText = notificationText,
        _userRefs = userRefs,
        _targetAudience = targetAudience,
        _initialPageName = initialPageName,
        _parameterData = parameterData,
        _numSent = numSent,
        _status = status,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "notification_title" field.
  String? _notificationTitle;
  String get notificationTitle => _notificationTitle ?? '';
  set notificationTitle(String? val) => _notificationTitle = val;

  bool hasNotificationTitle() => _notificationTitle != null;

  // "notification_text" field.
  String? _notificationText;
  String get notificationText => _notificationText ?? '';
  set notificationText(String? val) => _notificationText = val;

  bool hasNotificationText() => _notificationText != null;

  // "user_refs" field.
  String? _userRefs;
  String get userRefs => _userRefs ?? '';
  set userRefs(String? val) => _userRefs = val;

  bool hasUserRefs() => _userRefs != null;

  // "target_audience" field.
  String? _targetAudience;
  String get targetAudience => _targetAudience ?? '';
  set targetAudience(String? val) => _targetAudience = val;

  bool hasTargetAudience() => _targetAudience != null;

  // "initial_page_name" field.
  String? _initialPageName;
  String get initialPageName => _initialPageName ?? '';
  set initialPageName(String? val) => _initialPageName = val;

  bool hasInitialPageName() => _initialPageName != null;

  // "parameter_data" field.
  String? _parameterData;
  String get parameterData => _parameterData ?? '';
  set parameterData(String? val) => _parameterData = val;

  bool hasParameterData() => _parameterData != null;

  // "num_sent" field.
  int? _numSent;
  int get numSent => _numSent ?? 0;
  set numSent(int? val) => _numSent = val;

  void incrementNumSent(int amount) => numSent = numSent + amount;

  bool hasNumSent() => _numSent != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  static ListStruct fromMap(Map<String, dynamic> data) => ListStruct(
        id: data['id'] as String?,
        notificationTitle: data['notification_title'] as String?,
        notificationText: data['notification_text'] as String?,
        userRefs: data['user_refs'] as String?,
        targetAudience: data['target_audience'] as String?,
        initialPageName: data['initial_page_name'] as String?,
        parameterData: data['parameter_data'] as String?,
        numSent: castToType<int>(data['num_sent']),
        status: data['status'] as String?,
      );

  static ListStruct? maybeFromMap(dynamic data) =>
      data is Map ? ListStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'notification_title': _notificationTitle,
        'notification_text': _notificationText,
        'user_refs': _userRefs,
        'target_audience': _targetAudience,
        'initial_page_name': _initialPageName,
        'parameter_data': _parameterData,
        'num_sent': _numSent,
        'status': _status,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'notification_title': serializeParam(
          _notificationTitle,
          ParamType.String,
        ),
        'notification_text': serializeParam(
          _notificationText,
          ParamType.String,
        ),
        'user_refs': serializeParam(
          _userRefs,
          ParamType.String,
        ),
        'target_audience': serializeParam(
          _targetAudience,
          ParamType.String,
        ),
        'initial_page_name': serializeParam(
          _initialPageName,
          ParamType.String,
        ),
        'parameter_data': serializeParam(
          _parameterData,
          ParamType.String,
        ),
        'num_sent': serializeParam(
          _numSent,
          ParamType.int,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
      }.withoutNulls;

  static ListStruct fromSerializableMap(Map<String, dynamic> data) =>
      ListStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        notificationTitle: deserializeParam(
          data['notification_title'],
          ParamType.String,
          false,
        ),
        notificationText: deserializeParam(
          data['notification_text'],
          ParamType.String,
          false,
        ),
        userRefs: deserializeParam(
          data['user_refs'],
          ParamType.String,
          false,
        ),
        targetAudience: deserializeParam(
          data['target_audience'],
          ParamType.String,
          false,
        ),
        initialPageName: deserializeParam(
          data['initial_page_name'],
          ParamType.String,
          false,
        ),
        parameterData: deserializeParam(
          data['parameter_data'],
          ParamType.String,
          false,
        ),
        numSent: deserializeParam(
          data['num_sent'],
          ParamType.int,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ListStruct &&
        id == other.id &&
        notificationTitle == other.notificationTitle &&
        notificationText == other.notificationText &&
        userRefs == other.userRefs &&
        targetAudience == other.targetAudience &&
        initialPageName == other.initialPageName &&
        parameterData == other.parameterData &&
        numSent == other.numSent &&
        status == other.status;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        notificationTitle,
        notificationText,
        userRefs,
        targetAudience,
        initialPageName,
        parameterData,
        numSent,
        status
      ]);
}

ListStruct createListStruct({
  String? id,
  String? notificationTitle,
  String? notificationText,
  String? userRefs,
  String? targetAudience,
  String? initialPageName,
  String? parameterData,
  int? numSent,
  String? status,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ListStruct(
      id: id,
      notificationTitle: notificationTitle,
      notificationText: notificationText,
      userRefs: userRefs,
      targetAudience: targetAudience,
      initialPageName: initialPageName,
      parameterData: parameterData,
      numSent: numSent,
      status: status,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ListStruct? updateListStruct(
  ListStruct? list, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    list
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addListStructData(
  Map<String, dynamic> firestoreData,
  ListStruct? list,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (list == null) {
    return;
  }
  if (list.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && list.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final listData = getListFirestoreData(list, forFieldValue);
  final nestedData = listData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = list.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getListFirestoreData(
  ListStruct? list, [
  bool forFieldValue = false,
]) {
  if (list == null) {
    return {};
  }
  final firestoreData = mapToFirestore(list.toMap());

  // Add any Firestore field values
  mapToFirestore(list.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getListListFirestoreData(
  List<ListStruct>? lists,
) =>
    lists?.map((e) => getListFirestoreData(e, true)).toList() ?? [];

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationFireBaseModelStruct extends FFFirebaseStruct {
  NotificationFireBaseModelStruct({
    String? date,
    List<ListStruct>? list,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _date = date,
        _list = list,
        super(firestoreUtilData);

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "list" field.
  List<ListStruct>? _list;
  List<ListStruct> get list => _list ?? const [];
  set list(List<ListStruct>? val) => _list = val;

  void updateList(Function(List<ListStruct>) updateFn) {
    updateFn(_list ??= []);
  }

  bool hasList() => _list != null;

  static NotificationFireBaseModelStruct fromMap(Map<String, dynamic> data) =>
      NotificationFireBaseModelStruct(
        date: data['date'] as String?,
        list: getStructList(
          data['list'],
          ListStruct.fromMap,
        ),
      );

  static NotificationFireBaseModelStruct? maybeFromMap(dynamic data) => data
          is Map
      ? NotificationFireBaseModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'list': _list?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'list': serializeParam(
          _list,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static NotificationFireBaseModelStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      NotificationFireBaseModelStruct(
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        list: deserializeStructParam<ListStruct>(
          data['list'],
          ParamType.DataStruct,
          true,
          structBuilder: ListStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'NotificationFireBaseModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is NotificationFireBaseModelStruct &&
        date == other.date &&
        listEquality.equals(list, other.list);
  }

  @override
  int get hashCode => const ListEquality().hash([date, list]);
}

NotificationFireBaseModelStruct createNotificationFireBaseModelStruct({
  String? date,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    NotificationFireBaseModelStruct(
      date: date,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

NotificationFireBaseModelStruct? updateNotificationFireBaseModelStruct(
  NotificationFireBaseModelStruct? notificationFireBaseModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    notificationFireBaseModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addNotificationFireBaseModelStructData(
  Map<String, dynamic> firestoreData,
  NotificationFireBaseModelStruct? notificationFireBaseModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (notificationFireBaseModel == null) {
    return;
  }
  if (notificationFireBaseModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      notificationFireBaseModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final notificationFireBaseModelData =
      getNotificationFireBaseModelFirestoreData(
          notificationFireBaseModel, forFieldValue);
  final nestedData =
      notificationFireBaseModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      notificationFireBaseModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getNotificationFireBaseModelFirestoreData(
  NotificationFireBaseModelStruct? notificationFireBaseModel, [
  bool forFieldValue = false,
]) {
  if (notificationFireBaseModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(notificationFireBaseModel.toMap());

  // Add any Firestore field values
  mapToFirestore(notificationFireBaseModel.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getNotificationFireBaseModelListFirestoreData(
  List<NotificationFireBaseModelStruct>? notificationFireBaseModels,
) =>
    notificationFireBaseModels
        ?.map((e) => getNotificationFireBaseModelFirestoreData(e, true))
        .toList() ??
    [];

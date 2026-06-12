// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BlogModelStruct extends FFFirebaseStruct {
  BlogModelStruct({
    String? image,
    String? title,
    String? subtitle,
    String? date,
    String? description,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _image = image,
        _title = title,
        _subtitle = subtitle,
        _date = date,
        _description = description,
        super(firestoreUtilData);

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "subtitle" field.
  String? _subtitle;
  String get subtitle => _subtitle ?? '';
  set subtitle(String? val) => _subtitle = val;

  bool hasSubtitle() => _subtitle != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  static BlogModelStruct fromMap(Map<String, dynamic> data) => BlogModelStruct(
        image: data['image'] as String?,
        title: data['title'] as String?,
        subtitle: data['subtitle'] as String?,
        date: data['date'] as String?,
        description: data['description'] as String?,
      );

  static BlogModelStruct? maybeFromMap(dynamic data) => data is Map
      ? BlogModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'title': _title,
        'subtitle': _subtitle,
        'date': _date,
        'description': _description,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'subtitle': serializeParam(
          _subtitle,
          ParamType.String,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
      }.withoutNulls;

  static BlogModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      BlogModelStruct(
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        subtitle: deserializeParam(
          data['subtitle'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['date'],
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
  String toString() => 'BlogModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BlogModelStruct &&
        image == other.image &&
        title == other.title &&
        subtitle == other.subtitle &&
        date == other.date &&
        description == other.description;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([image, title, subtitle, date, description]);
}

BlogModelStruct createBlogModelStruct({
  String? image,
  String? title,
  String? subtitle,
  String? date,
  String? description,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BlogModelStruct(
      image: image,
      title: title,
      subtitle: subtitle,
      date: date,
      description: description,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BlogModelStruct? updateBlogModelStruct(
  BlogModelStruct? blogModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    blogModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBlogModelStructData(
  Map<String, dynamic> firestoreData,
  BlogModelStruct? blogModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (blogModel == null) {
    return;
  }
  if (blogModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && blogModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final blogModelData = getBlogModelFirestoreData(blogModel, forFieldValue);
  final nestedData = blogModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = blogModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBlogModelFirestoreData(
  BlogModelStruct? blogModel, [
  bool forFieldValue = false,
]) {
  if (blogModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(blogModel.toMap());

  // Add any Firestore field values
  mapToFirestore(blogModel.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBlogModelListFirestoreData(
  List<BlogModelStruct>? blogModels,
) =>
    blogModels?.map((e) => getBlogModelFirestoreData(e, true)).toList() ?? [];

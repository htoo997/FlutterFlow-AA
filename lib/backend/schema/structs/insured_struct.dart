// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class InsuredStruct extends FFFirebaseStruct {
  InsuredStruct({
    String? policyId,
    String? personID,
    String? birthDate,
    String? firstName,
    String? genderId,
    bool? isActive,
    String? lastName,
    String? nationalityId,
    String? nationalityName,
    String? genderReference,
    String? insuredStatus,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _policyId = policyId,
        _personID = personID,
        _birthDate = birthDate,
        _firstName = firstName,
        _genderId = genderId,
        _isActive = isActive,
        _lastName = lastName,
        _nationalityId = nationalityId,
        _nationalityName = nationalityName,
        _genderReference = genderReference,
        _insuredStatus = insuredStatus,
        super(firestoreUtilData);

  // "PolicyId" field.
  String? _policyId;
  String get policyId => _policyId ?? '';
  set policyId(String? val) => _policyId = val;

  bool hasPolicyId() => _policyId != null;

  // "PersonID" field.
  String? _personID;
  String get personID => _personID ?? '';
  set personID(String? val) => _personID = val;

  bool hasPersonID() => _personID != null;

  // "BirthDate" field.
  String? _birthDate;
  String get birthDate => _birthDate ?? '';
  set birthDate(String? val) => _birthDate = val;

  bool hasBirthDate() => _birthDate != null;

  // "FirstName" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  set firstName(String? val) => _firstName = val;

  bool hasFirstName() => _firstName != null;

  // "GenderId" field.
  String? _genderId;
  String get genderId => _genderId ?? '';
  set genderId(String? val) => _genderId = val;

  bool hasGenderId() => _genderId != null;

  // "IsActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  set isActive(bool? val) => _isActive = val;

  bool hasIsActive() => _isActive != null;

  // "LastName" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  set lastName(String? val) => _lastName = val;

  bool hasLastName() => _lastName != null;

  // "NationalityId" field.
  String? _nationalityId;
  String get nationalityId => _nationalityId ?? '';
  set nationalityId(String? val) => _nationalityId = val;

  bool hasNationalityId() => _nationalityId != null;

  // "NationalityName" field.
  String? _nationalityName;
  String get nationalityName => _nationalityName ?? '';
  set nationalityName(String? val) => _nationalityName = val;

  bool hasNationalityName() => _nationalityName != null;

  // "GenderReference" field.
  String? _genderReference;
  String get genderReference => _genderReference ?? '';
  set genderReference(String? val) => _genderReference = val;

  bool hasGenderReference() => _genderReference != null;

  // "InsuredStatus" field.
  String? _insuredStatus;
  String get insuredStatus => _insuredStatus ?? '';
  set insuredStatus(String? val) => _insuredStatus = val;

  bool hasInsuredStatus() => _insuredStatus != null;

  static InsuredStruct fromMap(Map<String, dynamic> data) => InsuredStruct(
        policyId: data['PolicyId'] as String?,
        personID: data['PersonID'] as String?,
        birthDate: data['BirthDate'] as String?,
        firstName: data['FirstName'] as String?,
        genderId: data['GenderId'] as String?,
        isActive: data['IsActive'] as bool?,
        lastName: data['LastName'] as String?,
        nationalityId: data['NationalityId'] as String?,
        nationalityName: data['NationalityName'] as String?,
        genderReference: data['GenderReference'] as String?,
        insuredStatus: data['InsuredStatus'] as String?,
      );

  static InsuredStruct? maybeFromMap(dynamic data) =>
      data is Map ? InsuredStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'PolicyId': _policyId,
        'PersonID': _personID,
        'BirthDate': _birthDate,
        'FirstName': _firstName,
        'GenderId': _genderId,
        'IsActive': _isActive,
        'LastName': _lastName,
        'NationalityId': _nationalityId,
        'NationalityName': _nationalityName,
        'GenderReference': _genderReference,
        'InsuredStatus': _insuredStatus,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'PolicyId': serializeParam(
          _policyId,
          ParamType.String,
        ),
        'PersonID': serializeParam(
          _personID,
          ParamType.String,
        ),
        'BirthDate': serializeParam(
          _birthDate,
          ParamType.String,
        ),
        'FirstName': serializeParam(
          _firstName,
          ParamType.String,
        ),
        'GenderId': serializeParam(
          _genderId,
          ParamType.String,
        ),
        'IsActive': serializeParam(
          _isActive,
          ParamType.bool,
        ),
        'LastName': serializeParam(
          _lastName,
          ParamType.String,
        ),
        'NationalityId': serializeParam(
          _nationalityId,
          ParamType.String,
        ),
        'NationalityName': serializeParam(
          _nationalityName,
          ParamType.String,
        ),
        'GenderReference': serializeParam(
          _genderReference,
          ParamType.String,
        ),
        'InsuredStatus': serializeParam(
          _insuredStatus,
          ParamType.String,
        ),
      }.withoutNulls;

  static InsuredStruct fromSerializableMap(Map<String, dynamic> data) =>
      InsuredStruct(
        policyId: deserializeParam(
          data['PolicyId'],
          ParamType.String,
          false,
        ),
        personID: deserializeParam(
          data['PersonID'],
          ParamType.String,
          false,
        ),
        birthDate: deserializeParam(
          data['BirthDate'],
          ParamType.String,
          false,
        ),
        firstName: deserializeParam(
          data['FirstName'],
          ParamType.String,
          false,
        ),
        genderId: deserializeParam(
          data['GenderId'],
          ParamType.String,
          false,
        ),
        isActive: deserializeParam(
          data['IsActive'],
          ParamType.bool,
          false,
        ),
        lastName: deserializeParam(
          data['LastName'],
          ParamType.String,
          false,
        ),
        nationalityId: deserializeParam(
          data['NationalityId'],
          ParamType.String,
          false,
        ),
        nationalityName: deserializeParam(
          data['NationalityName'],
          ParamType.String,
          false,
        ),
        genderReference: deserializeParam(
          data['GenderReference'],
          ParamType.String,
          false,
        ),
        insuredStatus: deserializeParam(
          data['InsuredStatus'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'InsuredStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is InsuredStruct &&
        policyId == other.policyId &&
        personID == other.personID &&
        birthDate == other.birthDate &&
        firstName == other.firstName &&
        genderId == other.genderId &&
        isActive == other.isActive &&
        lastName == other.lastName &&
        nationalityId == other.nationalityId &&
        nationalityName == other.nationalityName &&
        genderReference == other.genderReference &&
        insuredStatus == other.insuredStatus;
  }

  @override
  int get hashCode => const ListEquality().hash([
        policyId,
        personID,
        birthDate,
        firstName,
        genderId,
        isActive,
        lastName,
        nationalityId,
        nationalityName,
        genderReference,
        insuredStatus
      ]);
}

InsuredStruct createInsuredStruct({
  String? policyId,
  String? personID,
  String? birthDate,
  String? firstName,
  String? genderId,
  bool? isActive,
  String? lastName,
  String? nationalityId,
  String? nationalityName,
  String? genderReference,
  String? insuredStatus,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    InsuredStruct(
      policyId: policyId,
      personID: personID,
      birthDate: birthDate,
      firstName: firstName,
      genderId: genderId,
      isActive: isActive,
      lastName: lastName,
      nationalityId: nationalityId,
      nationalityName: nationalityName,
      genderReference: genderReference,
      insuredStatus: insuredStatus,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

InsuredStruct? updateInsuredStruct(
  InsuredStruct? insured, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    insured
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addInsuredStructData(
  Map<String, dynamic> firestoreData,
  InsuredStruct? insured,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (insured == null) {
    return;
  }
  if (insured.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && insured.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final insuredData = getInsuredFirestoreData(insured, forFieldValue);
  final nestedData = insuredData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = insured.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getInsuredFirestoreData(
  InsuredStruct? insured, [
  bool forFieldValue = false,
]) {
  if (insured == null) {
    return {};
  }
  final firestoreData = mapToFirestore(insured.toMap());

  // Add any Firestore field values
  mapToFirestore(insured.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getInsuredListFirestoreData(
  List<InsuredStruct>? insureds,
) =>
    insureds?.map((e) => getInsuredFirestoreData(e, true)).toList() ?? [];

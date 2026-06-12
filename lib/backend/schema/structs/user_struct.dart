// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class UserStruct extends FFFirebaseStruct {
  UserStruct({
    String? personID,
    String? clientID,
    String? country,
    String? primaryNumber,
    String? primaryCountryCode,
    String? secondaryNumber,
    String? secondaryCountryCode,
    String? address1,
    String? address2,
    String? address3,
    String? birthDate,
    String? city,
    String? createdBy,
    String? createdDate,
    String? firstName,
    String? genderId,
    bool? isActive,
    String? lastName,
    String? locationId,
    String? modifiedBy,
    String? modifiedDate,
    String? nationalityId,
    String? nationalityName,
    String? postCode,
    String? primaryEmail,
    String? primaryNumberId,
    String? salutationId,
    String? secondaryEmail,
    String? secondaryNumberId,
    String? state,
    String? nickName,
    String? genderReference,
    String? jwtToken,
    String? firebaseAuthEmail,
    String? middleName,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _personID = personID,
        _clientID = clientID,
        _country = country,
        _primaryNumber = primaryNumber,
        _primaryCountryCode = primaryCountryCode,
        _secondaryNumber = secondaryNumber,
        _secondaryCountryCode = secondaryCountryCode,
        _address1 = address1,
        _address2 = address2,
        _address3 = address3,
        _birthDate = birthDate,
        _city = city,
        _createdBy = createdBy,
        _createdDate = createdDate,
        _firstName = firstName,
        _genderId = genderId,
        _isActive = isActive,
        _lastName = lastName,
        _locationId = locationId,
        _modifiedBy = modifiedBy,
        _modifiedDate = modifiedDate,
        _nationalityId = nationalityId,
        _nationalityName = nationalityName,
        _postCode = postCode,
        _primaryEmail = primaryEmail,
        _primaryNumberId = primaryNumberId,
        _salutationId = salutationId,
        _secondaryEmail = secondaryEmail,
        _secondaryNumberId = secondaryNumberId,
        _state = state,
        _nickName = nickName,
        _genderReference = genderReference,
        _jwtToken = jwtToken,
        _firebaseAuthEmail = firebaseAuthEmail,
        _middleName = middleName,
        super(firestoreUtilData);

  // "PersonID" field.
  String? _personID;
  String get personID => _personID ?? '';
  set personID(String? val) => _personID = val;

  bool hasPersonID() => _personID != null;

  // "ClientID" field.
  String? _clientID;
  String get clientID => _clientID ?? '';
  set clientID(String? val) => _clientID = val;

  bool hasClientID() => _clientID != null;

  // "Country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  // "PrimaryNumber" field.
  String? _primaryNumber;
  String get primaryNumber => _primaryNumber ?? '';
  set primaryNumber(String? val) => _primaryNumber = val;

  bool hasPrimaryNumber() => _primaryNumber != null;

  // "PrimaryCountryCode" field.
  String? _primaryCountryCode;
  String get primaryCountryCode => _primaryCountryCode ?? '';
  set primaryCountryCode(String? val) => _primaryCountryCode = val;

  bool hasPrimaryCountryCode() => _primaryCountryCode != null;

  // "SecondaryNumber" field.
  String? _secondaryNumber;
  String get secondaryNumber => _secondaryNumber ?? '';
  set secondaryNumber(String? val) => _secondaryNumber = val;

  bool hasSecondaryNumber() => _secondaryNumber != null;

  // "SecondaryCountryCode" field.
  String? _secondaryCountryCode;
  String get secondaryCountryCode => _secondaryCountryCode ?? '';
  set secondaryCountryCode(String? val) => _secondaryCountryCode = val;

  bool hasSecondaryCountryCode() => _secondaryCountryCode != null;

  // "Address1" field.
  String? _address1;
  String get address1 => _address1 ?? '';
  set address1(String? val) => _address1 = val;

  bool hasAddress1() => _address1 != null;

  // "Address2" field.
  String? _address2;
  String get address2 => _address2 ?? '';
  set address2(String? val) => _address2 = val;

  bool hasAddress2() => _address2 != null;

  // "Address3" field.
  String? _address3;
  String get address3 => _address3 ?? '';
  set address3(String? val) => _address3 = val;

  bool hasAddress3() => _address3 != null;

  // "BirthDate" field.
  String? _birthDate;
  String get birthDate => _birthDate ?? '';
  set birthDate(String? val) => _birthDate = val;

  bool hasBirthDate() => _birthDate != null;

  // "City" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "CreatedBy" field.
  String? _createdBy;
  String get createdBy => _createdBy ?? '';
  set createdBy(String? val) => _createdBy = val;

  bool hasCreatedBy() => _createdBy != null;

  // "CreatedDate" field.
  String? _createdDate;
  String get createdDate => _createdDate ?? '';
  set createdDate(String? val) => _createdDate = val;

  bool hasCreatedDate() => _createdDate != null;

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

  // "LocationId" field.
  String? _locationId;
  String get locationId => _locationId ?? '';
  set locationId(String? val) => _locationId = val;

  bool hasLocationId() => _locationId != null;

  // "ModifiedBy" field.
  String? _modifiedBy;
  String get modifiedBy => _modifiedBy ?? '';
  set modifiedBy(String? val) => _modifiedBy = val;

  bool hasModifiedBy() => _modifiedBy != null;

  // "ModifiedDate" field.
  String? _modifiedDate;
  String get modifiedDate => _modifiedDate ?? '';
  set modifiedDate(String? val) => _modifiedDate = val;

  bool hasModifiedDate() => _modifiedDate != null;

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

  // "PostCode" field.
  String? _postCode;
  String get postCode => _postCode ?? '';
  set postCode(String? val) => _postCode = val;

  bool hasPostCode() => _postCode != null;

  // "PrimaryEmail" field.
  String? _primaryEmail;
  String get primaryEmail => _primaryEmail ?? '';
  set primaryEmail(String? val) => _primaryEmail = val;

  bool hasPrimaryEmail() => _primaryEmail != null;

  // "PrimaryNumberId" field.
  String? _primaryNumberId;
  String get primaryNumberId => _primaryNumberId ?? '';
  set primaryNumberId(String? val) => _primaryNumberId = val;

  bool hasPrimaryNumberId() => _primaryNumberId != null;

  // "SalutationId" field.
  String? _salutationId;
  String get salutationId => _salutationId ?? '';
  set salutationId(String? val) => _salutationId = val;

  bool hasSalutationId() => _salutationId != null;

  // "SecondaryEmail" field.
  String? _secondaryEmail;
  String get secondaryEmail => _secondaryEmail ?? '';
  set secondaryEmail(String? val) => _secondaryEmail = val;

  bool hasSecondaryEmail() => _secondaryEmail != null;

  // "SecondaryNumberId" field.
  String? _secondaryNumberId;
  String get secondaryNumberId => _secondaryNumberId ?? '';
  set secondaryNumberId(String? val) => _secondaryNumberId = val;

  bool hasSecondaryNumberId() => _secondaryNumberId != null;

  // "State" field.
  String? _state;
  String get state => _state ?? '';
  set state(String? val) => _state = val;

  bool hasState() => _state != null;

  // "NickName" field.
  String? _nickName;
  String get nickName => _nickName ?? '';
  set nickName(String? val) => _nickName = val;

  bool hasNickName() => _nickName != null;

  // "GenderReference" field.
  String? _genderReference;
  String get genderReference => _genderReference ?? '';
  set genderReference(String? val) => _genderReference = val;

  bool hasGenderReference() => _genderReference != null;

  // "jwt_token" field.
  String? _jwtToken;
  String get jwtToken => _jwtToken ?? '';
  set jwtToken(String? val) => _jwtToken = val;

  bool hasJwtToken() => _jwtToken != null;

  // "firebase_auth_email" field.
  String? _firebaseAuthEmail;
  String get firebaseAuthEmail => _firebaseAuthEmail ?? '';
  set firebaseAuthEmail(String? val) => _firebaseAuthEmail = val;

  bool hasFirebaseAuthEmail() => _firebaseAuthEmail != null;

  // "MiddleName" field.
  String? _middleName;
  String get middleName => _middleName ?? '';
  set middleName(String? val) => _middleName = val;

  bool hasMiddleName() => _middleName != null;

  static UserStruct fromMap(Map<String, dynamic> data) => UserStruct(
        personID: data['PersonID'] as String?,
        clientID: data['ClientID'] as String?,
        country: data['Country'] as String?,
        primaryNumber: data['PrimaryNumber'] as String?,
        primaryCountryCode: data['PrimaryCountryCode'] as String?,
        secondaryNumber: data['SecondaryNumber'] as String?,
        secondaryCountryCode: data['SecondaryCountryCode'] as String?,
        address1: data['Address1'] as String?,
        address2: data['Address2'] as String?,
        address3: data['Address3'] as String?,
        birthDate: data['BirthDate'] as String?,
        city: data['City'] as String?,
        createdBy: data['CreatedBy'] as String?,
        createdDate: data['CreatedDate'] as String?,
        firstName: data['FirstName'] as String?,
        genderId: data['GenderId'] as String?,
        isActive: data['IsActive'] as bool?,
        lastName: data['LastName'] as String?,
        locationId: data['LocationId'] as String?,
        modifiedBy: data['ModifiedBy'] as String?,
        modifiedDate: data['ModifiedDate'] as String?,
        nationalityId: data['NationalityId'] as String?,
        nationalityName: data['NationalityName'] as String?,
        postCode: data['PostCode'] as String?,
        primaryEmail: data['PrimaryEmail'] as String?,
        primaryNumberId: data['PrimaryNumberId'] as String?,
        salutationId: data['SalutationId'] as String?,
        secondaryEmail: data['SecondaryEmail'] as String?,
        secondaryNumberId: data['SecondaryNumberId'] as String?,
        state: data['State'] as String?,
        nickName: data['NickName'] as String?,
        genderReference: data['GenderReference'] as String?,
        jwtToken: data['jwt_token'] as String?,
        firebaseAuthEmail: data['firebase_auth_email'] as String?,
        middleName: data['MiddleName'] as String?,
      );

  static UserStruct? maybeFromMap(dynamic data) =>
      data is Map ? UserStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'PersonID': _personID,
        'ClientID': _clientID,
        'Country': _country,
        'PrimaryNumber': _primaryNumber,
        'PrimaryCountryCode': _primaryCountryCode,
        'SecondaryNumber': _secondaryNumber,
        'SecondaryCountryCode': _secondaryCountryCode,
        'Address1': _address1,
        'Address2': _address2,
        'Address3': _address3,
        'BirthDate': _birthDate,
        'City': _city,
        'CreatedBy': _createdBy,
        'CreatedDate': _createdDate,
        'FirstName': _firstName,
        'GenderId': _genderId,
        'IsActive': _isActive,
        'LastName': _lastName,
        'LocationId': _locationId,
        'ModifiedBy': _modifiedBy,
        'ModifiedDate': _modifiedDate,
        'NationalityId': _nationalityId,
        'NationalityName': _nationalityName,
        'PostCode': _postCode,
        'PrimaryEmail': _primaryEmail,
        'PrimaryNumberId': _primaryNumberId,
        'SalutationId': _salutationId,
        'SecondaryEmail': _secondaryEmail,
        'SecondaryNumberId': _secondaryNumberId,
        'State': _state,
        'NickName': _nickName,
        'GenderReference': _genderReference,
        'jwt_token': _jwtToken,
        'firebase_auth_email': _firebaseAuthEmail,
        'MiddleName': _middleName,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'PersonID': serializeParam(
          _personID,
          ParamType.String,
        ),
        'ClientID': serializeParam(
          _clientID,
          ParamType.String,
        ),
        'Country': serializeParam(
          _country,
          ParamType.String,
        ),
        'PrimaryNumber': serializeParam(
          _primaryNumber,
          ParamType.String,
        ),
        'PrimaryCountryCode': serializeParam(
          _primaryCountryCode,
          ParamType.String,
        ),
        'SecondaryNumber': serializeParam(
          _secondaryNumber,
          ParamType.String,
        ),
        'SecondaryCountryCode': serializeParam(
          _secondaryCountryCode,
          ParamType.String,
        ),
        'Address1': serializeParam(
          _address1,
          ParamType.String,
        ),
        'Address2': serializeParam(
          _address2,
          ParamType.String,
        ),
        'Address3': serializeParam(
          _address3,
          ParamType.String,
        ),
        'BirthDate': serializeParam(
          _birthDate,
          ParamType.String,
        ),
        'City': serializeParam(
          _city,
          ParamType.String,
        ),
        'CreatedBy': serializeParam(
          _createdBy,
          ParamType.String,
        ),
        'CreatedDate': serializeParam(
          _createdDate,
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
        'LocationId': serializeParam(
          _locationId,
          ParamType.String,
        ),
        'ModifiedBy': serializeParam(
          _modifiedBy,
          ParamType.String,
        ),
        'ModifiedDate': serializeParam(
          _modifiedDate,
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
        'PostCode': serializeParam(
          _postCode,
          ParamType.String,
        ),
        'PrimaryEmail': serializeParam(
          _primaryEmail,
          ParamType.String,
        ),
        'PrimaryNumberId': serializeParam(
          _primaryNumberId,
          ParamType.String,
        ),
        'SalutationId': serializeParam(
          _salutationId,
          ParamType.String,
        ),
        'SecondaryEmail': serializeParam(
          _secondaryEmail,
          ParamType.String,
        ),
        'SecondaryNumberId': serializeParam(
          _secondaryNumberId,
          ParamType.String,
        ),
        'State': serializeParam(
          _state,
          ParamType.String,
        ),
        'NickName': serializeParam(
          _nickName,
          ParamType.String,
        ),
        'GenderReference': serializeParam(
          _genderReference,
          ParamType.String,
        ),
        'jwt_token': serializeParam(
          _jwtToken,
          ParamType.String,
        ),
        'firebase_auth_email': serializeParam(
          _firebaseAuthEmail,
          ParamType.String,
        ),
        'MiddleName': serializeParam(
          _middleName,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserStruct(
        personID: deserializeParam(
          data['PersonID'],
          ParamType.String,
          false,
        ),
        clientID: deserializeParam(
          data['ClientID'],
          ParamType.String,
          false,
        ),
        country: deserializeParam(
          data['Country'],
          ParamType.String,
          false,
        ),
        primaryNumber: deserializeParam(
          data['PrimaryNumber'],
          ParamType.String,
          false,
        ),
        primaryCountryCode: deserializeParam(
          data['PrimaryCountryCode'],
          ParamType.String,
          false,
        ),
        secondaryNumber: deserializeParam(
          data['SecondaryNumber'],
          ParamType.String,
          false,
        ),
        secondaryCountryCode: deserializeParam(
          data['SecondaryCountryCode'],
          ParamType.String,
          false,
        ),
        address1: deserializeParam(
          data['Address1'],
          ParamType.String,
          false,
        ),
        address2: deserializeParam(
          data['Address2'],
          ParamType.String,
          false,
        ),
        address3: deserializeParam(
          data['Address3'],
          ParamType.String,
          false,
        ),
        birthDate: deserializeParam(
          data['BirthDate'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['City'],
          ParamType.String,
          false,
        ),
        createdBy: deserializeParam(
          data['CreatedBy'],
          ParamType.String,
          false,
        ),
        createdDate: deserializeParam(
          data['CreatedDate'],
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
        locationId: deserializeParam(
          data['LocationId'],
          ParamType.String,
          false,
        ),
        modifiedBy: deserializeParam(
          data['ModifiedBy'],
          ParamType.String,
          false,
        ),
        modifiedDate: deserializeParam(
          data['ModifiedDate'],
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
        postCode: deserializeParam(
          data['PostCode'],
          ParamType.String,
          false,
        ),
        primaryEmail: deserializeParam(
          data['PrimaryEmail'],
          ParamType.String,
          false,
        ),
        primaryNumberId: deserializeParam(
          data['PrimaryNumberId'],
          ParamType.String,
          false,
        ),
        salutationId: deserializeParam(
          data['SalutationId'],
          ParamType.String,
          false,
        ),
        secondaryEmail: deserializeParam(
          data['SecondaryEmail'],
          ParamType.String,
          false,
        ),
        secondaryNumberId: deserializeParam(
          data['SecondaryNumberId'],
          ParamType.String,
          false,
        ),
        state: deserializeParam(
          data['State'],
          ParamType.String,
          false,
        ),
        nickName: deserializeParam(
          data['NickName'],
          ParamType.String,
          false,
        ),
        genderReference: deserializeParam(
          data['GenderReference'],
          ParamType.String,
          false,
        ),
        jwtToken: deserializeParam(
          data['jwt_token'],
          ParamType.String,
          false,
        ),
        firebaseAuthEmail: deserializeParam(
          data['firebase_auth_email'],
          ParamType.String,
          false,
        ),
        middleName: deserializeParam(
          data['MiddleName'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserStruct &&
        personID == other.personID &&
        clientID == other.clientID &&
        country == other.country &&
        primaryNumber == other.primaryNumber &&
        primaryCountryCode == other.primaryCountryCode &&
        secondaryNumber == other.secondaryNumber &&
        secondaryCountryCode == other.secondaryCountryCode &&
        address1 == other.address1 &&
        address2 == other.address2 &&
        address3 == other.address3 &&
        birthDate == other.birthDate &&
        city == other.city &&
        createdBy == other.createdBy &&
        createdDate == other.createdDate &&
        firstName == other.firstName &&
        genderId == other.genderId &&
        isActive == other.isActive &&
        lastName == other.lastName &&
        locationId == other.locationId &&
        modifiedBy == other.modifiedBy &&
        modifiedDate == other.modifiedDate &&
        nationalityId == other.nationalityId &&
        nationalityName == other.nationalityName &&
        postCode == other.postCode &&
        primaryEmail == other.primaryEmail &&
        primaryNumberId == other.primaryNumberId &&
        salutationId == other.salutationId &&
        secondaryEmail == other.secondaryEmail &&
        secondaryNumberId == other.secondaryNumberId &&
        state == other.state &&
        nickName == other.nickName &&
        genderReference == other.genderReference &&
        jwtToken == other.jwtToken &&
        firebaseAuthEmail == other.firebaseAuthEmail &&
        middleName == other.middleName;
  }

  @override
  int get hashCode => const ListEquality().hash([
        personID,
        clientID,
        country,
        primaryNumber,
        primaryCountryCode,
        secondaryNumber,
        secondaryCountryCode,
        address1,
        address2,
        address3,
        birthDate,
        city,
        createdBy,
        createdDate,
        firstName,
        genderId,
        isActive,
        lastName,
        locationId,
        modifiedBy,
        modifiedDate,
        nationalityId,
        nationalityName,
        postCode,
        primaryEmail,
        primaryNumberId,
        salutationId,
        secondaryEmail,
        secondaryNumberId,
        state,
        nickName,
        genderReference,
        jwtToken,
        firebaseAuthEmail,
        middleName
      ]);
}

UserStruct createUserStruct({
  String? personID,
  String? clientID,
  String? country,
  String? primaryNumber,
  String? primaryCountryCode,
  String? secondaryNumber,
  String? secondaryCountryCode,
  String? address1,
  String? address2,
  String? address3,
  String? birthDate,
  String? city,
  String? createdBy,
  String? createdDate,
  String? firstName,
  String? genderId,
  bool? isActive,
  String? lastName,
  String? locationId,
  String? modifiedBy,
  String? modifiedDate,
  String? nationalityId,
  String? nationalityName,
  String? postCode,
  String? primaryEmail,
  String? primaryNumberId,
  String? salutationId,
  String? secondaryEmail,
  String? secondaryNumberId,
  String? state,
  String? nickName,
  String? genderReference,
  String? jwtToken,
  String? firebaseAuthEmail,
  String? middleName,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserStruct(
      personID: personID,
      clientID: clientID,
      country: country,
      primaryNumber: primaryNumber,
      primaryCountryCode: primaryCountryCode,
      secondaryNumber: secondaryNumber,
      secondaryCountryCode: secondaryCountryCode,
      address1: address1,
      address2: address2,
      address3: address3,
      birthDate: birthDate,
      city: city,
      createdBy: createdBy,
      createdDate: createdDate,
      firstName: firstName,
      genderId: genderId,
      isActive: isActive,
      lastName: lastName,
      locationId: locationId,
      modifiedBy: modifiedBy,
      modifiedDate: modifiedDate,
      nationalityId: nationalityId,
      nationalityName: nationalityName,
      postCode: postCode,
      primaryEmail: primaryEmail,
      primaryNumberId: primaryNumberId,
      salutationId: salutationId,
      secondaryEmail: secondaryEmail,
      secondaryNumberId: secondaryNumberId,
      state: state,
      nickName: nickName,
      genderReference: genderReference,
      jwtToken: jwtToken,
      firebaseAuthEmail: firebaseAuthEmail,
      middleName: middleName,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserStruct? updateUserStruct(
  UserStruct? user, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    user
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserStructData(
  Map<String, dynamic> firestoreData,
  UserStruct? user,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (user == null) {
    return;
  }
  if (user.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && user.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userData = getUserFirestoreData(user, forFieldValue);
  final nestedData = userData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = user.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserFirestoreData(
  UserStruct? user, [
  bool forFieldValue = false,
]) {
  if (user == null) {
    return {};
  }
  final firestoreData = mapToFirestore(user.toMap());

  // Add any Firestore field values
  mapToFirestore(user.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserListFirestoreData(
  List<UserStruct>? users,
) =>
    users?.map((e) => getUserFirestoreData(e, true)).toList() ?? [];

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PolicyModelStruct extends FFFirebaseStruct {
  PolicyModelStruct({
    String? id,
    int? brokerCommissionFrequency,
    double? brokerCommissionPremium,
    double? commissionRate,
    String? createdBy,
    String? createdDate,
    String? endDate,
    double? grossPremium,
    bool? initialPremiumPaid,
    bool? isActive,
    bool? isRenewal,
    String? modifiedDate,
    double? productPremium,
    String? policyReference,
    String? renewalFlagID,
    int? saleDiscount,
    String? startDate,
    String? accountManagementTeamId,
    String? brokerId,
    String? brokerName,
    String? cDFDocumentId,
    String? clientId,
    String? enquiryDocumentId,
    String? filledApplicationId,
    String? generatorId,
    String? generatorName,
    String? locationId,
    String? policyStatusId,
    String? policyStatusName,
    String? premiumCurrencyId,
    String? premiumCurrencyName,
    String? productId,
    String? productTypeId,
    String? productTypeName,
    String? accountSupervisorId,
    String? payFrequencyId,
    String? payFrequency,
    String? renewalPolicyId,
    String? lapsedDate,
    String? squanderDate,
    String? businessUnitId,
    int? subPolicyCount,
    String? accountOpenDate,
    String? paymentType,
    String? locationName,
    String? clientID,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _brokerCommissionFrequency = brokerCommissionFrequency,
        _brokerCommissionPremium = brokerCommissionPremium,
        _commissionRate = commissionRate,
        _createdBy = createdBy,
        _createdDate = createdDate,
        _endDate = endDate,
        _grossPremium = grossPremium,
        _initialPremiumPaid = initialPremiumPaid,
        _isActive = isActive,
        _isRenewal = isRenewal,
        _modifiedDate = modifiedDate,
        _productPremium = productPremium,
        _policyReference = policyReference,
        _renewalFlagID = renewalFlagID,
        _saleDiscount = saleDiscount,
        _startDate = startDate,
        _accountManagementTeamId = accountManagementTeamId,
        _brokerId = brokerId,
        _brokerName = brokerName,
        _cDFDocumentId = cDFDocumentId,
        _clientId = clientId,
        _enquiryDocumentId = enquiryDocumentId,
        _filledApplicationId = filledApplicationId,
        _generatorId = generatorId,
        _generatorName = generatorName,
        _locationId = locationId,
        _policyStatusId = policyStatusId,
        _policyStatusName = policyStatusName,
        _premiumCurrencyId = premiumCurrencyId,
        _premiumCurrencyName = premiumCurrencyName,
        _productId = productId,
        _productTypeId = productTypeId,
        _productTypeName = productTypeName,
        _accountSupervisorId = accountSupervisorId,
        _payFrequencyId = payFrequencyId,
        _payFrequency = payFrequency,
        _renewalPolicyId = renewalPolicyId,
        _lapsedDate = lapsedDate,
        _squanderDate = squanderDate,
        _businessUnitId = businessUnitId,
        _subPolicyCount = subPolicyCount,
        _accountOpenDate = accountOpenDate,
        _paymentType = paymentType,
        _locationName = locationName,
        _clientID = clientID,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "BrokerCommissionFrequency" field.
  int? _brokerCommissionFrequency;
  int get brokerCommissionFrequency => _brokerCommissionFrequency ?? 0;
  set brokerCommissionFrequency(int? val) => _brokerCommissionFrequency = val;

  void incrementBrokerCommissionFrequency(int amount) =>
      brokerCommissionFrequency = brokerCommissionFrequency + amount;

  bool hasBrokerCommissionFrequency() => _brokerCommissionFrequency != null;

  // "BrokerCommissionPremium" field.
  double? _brokerCommissionPremium;
  double get brokerCommissionPremium => _brokerCommissionPremium ?? 0.0;
  set brokerCommissionPremium(double? val) => _brokerCommissionPremium = val;

  void incrementBrokerCommissionPremium(double amount) =>
      brokerCommissionPremium = brokerCommissionPremium + amount;

  bool hasBrokerCommissionPremium() => _brokerCommissionPremium != null;

  // "CommissionRate" field.
  double? _commissionRate;
  double get commissionRate => _commissionRate ?? 0.0;
  set commissionRate(double? val) => _commissionRate = val;

  void incrementCommissionRate(double amount) =>
      commissionRate = commissionRate + amount;

  bool hasCommissionRate() => _commissionRate != null;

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

  // "EndDate" field.
  String? _endDate;
  String get endDate => _endDate ?? '';
  set endDate(String? val) => _endDate = val;

  bool hasEndDate() => _endDate != null;

  // "GrossPremium" field.
  double? _grossPremium;
  double get grossPremium => _grossPremium ?? 0.0;
  set grossPremium(double? val) => _grossPremium = val;

  void incrementGrossPremium(double amount) =>
      grossPremium = grossPremium + amount;

  bool hasGrossPremium() => _grossPremium != null;

  // "InitialPremiumPaid" field.
  bool? _initialPremiumPaid;
  bool get initialPremiumPaid => _initialPremiumPaid ?? false;
  set initialPremiumPaid(bool? val) => _initialPremiumPaid = val;

  bool hasInitialPremiumPaid() => _initialPremiumPaid != null;

  // "IsActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  set isActive(bool? val) => _isActive = val;

  bool hasIsActive() => _isActive != null;

  // "IsRenewal" field.
  bool? _isRenewal;
  bool get isRenewal => _isRenewal ?? false;
  set isRenewal(bool? val) => _isRenewal = val;

  bool hasIsRenewal() => _isRenewal != null;

  // "ModifiedDate" field.
  String? _modifiedDate;
  String get modifiedDate => _modifiedDate ?? '';
  set modifiedDate(String? val) => _modifiedDate = val;

  bool hasModifiedDate() => _modifiedDate != null;

  // "ProductPremium" field.
  double? _productPremium;
  double get productPremium => _productPremium ?? 0.0;
  set productPremium(double? val) => _productPremium = val;

  void incrementProductPremium(double amount) =>
      productPremium = productPremium + amount;

  bool hasProductPremium() => _productPremium != null;

  // "PolicyReference" field.
  String? _policyReference;
  String get policyReference => _policyReference ?? '';
  set policyReference(String? val) => _policyReference = val;

  bool hasPolicyReference() => _policyReference != null;

  // "RenewalFlagID" field.
  String? _renewalFlagID;
  String get renewalFlagID => _renewalFlagID ?? '';
  set renewalFlagID(String? val) => _renewalFlagID = val;

  bool hasRenewalFlagID() => _renewalFlagID != null;

  // "SaleDiscount" field.
  int? _saleDiscount;
  int get saleDiscount => _saleDiscount ?? 0;
  set saleDiscount(int? val) => _saleDiscount = val;

  void incrementSaleDiscount(int amount) =>
      saleDiscount = saleDiscount + amount;

  bool hasSaleDiscount() => _saleDiscount != null;

  // "StartDate" field.
  String? _startDate;
  String get startDate => _startDate ?? '';
  set startDate(String? val) => _startDate = val;

  bool hasStartDate() => _startDate != null;

  // "AccountManagementTeamId" field.
  String? _accountManagementTeamId;
  String get accountManagementTeamId => _accountManagementTeamId ?? '';
  set accountManagementTeamId(String? val) => _accountManagementTeamId = val;

  bool hasAccountManagementTeamId() => _accountManagementTeamId != null;

  // "BrokerId" field.
  String? _brokerId;
  String get brokerId => _brokerId ?? '';
  set brokerId(String? val) => _brokerId = val;

  bool hasBrokerId() => _brokerId != null;

  // "BrokerName" field.
  String? _brokerName;
  String get brokerName => _brokerName ?? '';
  set brokerName(String? val) => _brokerName = val;

  bool hasBrokerName() => _brokerName != null;

  // "CDF_DocumentId" field.
  String? _cDFDocumentId;
  String get cDFDocumentId => _cDFDocumentId ?? '';
  set cDFDocumentId(String? val) => _cDFDocumentId = val;

  bool hasCDFDocumentId() => _cDFDocumentId != null;

  // "ClientId" field.
  String? _clientId;
  String get clientId => _clientId ?? '';
  set clientId(String? val) => _clientId = val;

  bool hasClientId() => _clientId != null;

  // "Enquiry_DocumentId" field.
  String? _enquiryDocumentId;
  String get enquiryDocumentId => _enquiryDocumentId ?? '';
  set enquiryDocumentId(String? val) => _enquiryDocumentId = val;

  bool hasEnquiryDocumentId() => _enquiryDocumentId != null;

  // "Filled_ApplicationId" field.
  String? _filledApplicationId;
  String get filledApplicationId => _filledApplicationId ?? '';
  set filledApplicationId(String? val) => _filledApplicationId = val;

  bool hasFilledApplicationId() => _filledApplicationId != null;

  // "GeneratorId" field.
  String? _generatorId;
  String get generatorId => _generatorId ?? '';
  set generatorId(String? val) => _generatorId = val;

  bool hasGeneratorId() => _generatorId != null;

  // "GeneratorName" field.
  String? _generatorName;
  String get generatorName => _generatorName ?? '';
  set generatorName(String? val) => _generatorName = val;

  bool hasGeneratorName() => _generatorName != null;

  // "LocationId" field.
  String? _locationId;
  String get locationId => _locationId ?? '';
  set locationId(String? val) => _locationId = val;

  bool hasLocationId() => _locationId != null;

  // "PolicyStatusId" field.
  String? _policyStatusId;
  String get policyStatusId => _policyStatusId ?? '';
  set policyStatusId(String? val) => _policyStatusId = val;

  bool hasPolicyStatusId() => _policyStatusId != null;

  // "PolicyStatusName" field.
  String? _policyStatusName;
  String get policyStatusName => _policyStatusName ?? '';
  set policyStatusName(String? val) => _policyStatusName = val;

  bool hasPolicyStatusName() => _policyStatusName != null;

  // "PremiumCurrencyId" field.
  String? _premiumCurrencyId;
  String get premiumCurrencyId => _premiumCurrencyId ?? '';
  set premiumCurrencyId(String? val) => _premiumCurrencyId = val;

  bool hasPremiumCurrencyId() => _premiumCurrencyId != null;

  // "PremiumCurrencyName" field.
  String? _premiumCurrencyName;
  String get premiumCurrencyName => _premiumCurrencyName ?? '';
  set premiumCurrencyName(String? val) => _premiumCurrencyName = val;

  bool hasPremiumCurrencyName() => _premiumCurrencyName != null;

  // "ProductId" field.
  String? _productId;
  String get productId => _productId ?? '';
  set productId(String? val) => _productId = val;

  bool hasProductId() => _productId != null;

  // "ProductTypeId" field.
  String? _productTypeId;
  String get productTypeId => _productTypeId ?? '';
  set productTypeId(String? val) => _productTypeId = val;

  bool hasProductTypeId() => _productTypeId != null;

  // "ProductTypeName" field.
  String? _productTypeName;
  String get productTypeName => _productTypeName ?? '';
  set productTypeName(String? val) => _productTypeName = val;

  bool hasProductTypeName() => _productTypeName != null;

  // "AccountSupervisorId" field.
  String? _accountSupervisorId;
  String get accountSupervisorId => _accountSupervisorId ?? '';
  set accountSupervisorId(String? val) => _accountSupervisorId = val;

  bool hasAccountSupervisorId() => _accountSupervisorId != null;

  // "PayFrequencyId" field.
  String? _payFrequencyId;
  String get payFrequencyId => _payFrequencyId ?? '';
  set payFrequencyId(String? val) => _payFrequencyId = val;

  bool hasPayFrequencyId() => _payFrequencyId != null;

  // "PayFrequency" field.
  String? _payFrequency;
  String get payFrequency => _payFrequency ?? '';
  set payFrequency(String? val) => _payFrequency = val;

  bool hasPayFrequency() => _payFrequency != null;

  // "RenewalPolicyId" field.
  String? _renewalPolicyId;
  String get renewalPolicyId => _renewalPolicyId ?? '';
  set renewalPolicyId(String? val) => _renewalPolicyId = val;

  bool hasRenewalPolicyId() => _renewalPolicyId != null;

  // "LapsedDate" field.
  String? _lapsedDate;
  String get lapsedDate => _lapsedDate ?? '';
  set lapsedDate(String? val) => _lapsedDate = val;

  bool hasLapsedDate() => _lapsedDate != null;

  // "SquanderDate" field.
  String? _squanderDate;
  String get squanderDate => _squanderDate ?? '';
  set squanderDate(String? val) => _squanderDate = val;

  bool hasSquanderDate() => _squanderDate != null;

  // "BusinessUnitId" field.
  String? _businessUnitId;
  String get businessUnitId => _businessUnitId ?? '';
  set businessUnitId(String? val) => _businessUnitId = val;

  bool hasBusinessUnitId() => _businessUnitId != null;

  // "SubPolicyCount" field.
  int? _subPolicyCount;
  int get subPolicyCount => _subPolicyCount ?? 0;
  set subPolicyCount(int? val) => _subPolicyCount = val;

  void incrementSubPolicyCount(int amount) =>
      subPolicyCount = subPolicyCount + amount;

  bool hasSubPolicyCount() => _subPolicyCount != null;

  // "AccountOpenDate" field.
  String? _accountOpenDate;
  String get accountOpenDate => _accountOpenDate ?? '';
  set accountOpenDate(String? val) => _accountOpenDate = val;

  bool hasAccountOpenDate() => _accountOpenDate != null;

  // "PaymentType" field.
  String? _paymentType;
  String get paymentType => _paymentType ?? '';
  set paymentType(String? val) => _paymentType = val;

  bool hasPaymentType() => _paymentType != null;

  // "LocationName" field.
  String? _locationName;
  String get locationName => _locationName ?? '';
  set locationName(String? val) => _locationName = val;

  bool hasLocationName() => _locationName != null;

  // "ClientID" field.
  String? _clientID;
  String get clientID => _clientID ?? '';
  set clientID(String? val) => _clientID = val;

  bool hasClientID() => _clientID != null;

  static PolicyModelStruct fromMap(Map<String, dynamic> data) =>
      PolicyModelStruct(
        id: data['id'] as String?,
        brokerCommissionFrequency:
            castToType<int>(data['BrokerCommissionFrequency']),
        brokerCommissionPremium:
            castToType<double>(data['BrokerCommissionPremium']),
        commissionRate: castToType<double>(data['CommissionRate']),
        createdBy: data['CreatedBy'] as String?,
        createdDate: data['CreatedDate'] as String?,
        endDate: data['EndDate'] as String?,
        grossPremium: castToType<double>(data['GrossPremium']),
        initialPremiumPaid: data['InitialPremiumPaid'] as bool?,
        isActive: data['IsActive'] as bool?,
        isRenewal: data['IsRenewal'] as bool?,
        modifiedDate: data['ModifiedDate'] as String?,
        productPremium: castToType<double>(data['ProductPremium']),
        policyReference: data['PolicyReference'] as String?,
        renewalFlagID: data['RenewalFlagID'] as String?,
        saleDiscount: castToType<int>(data['SaleDiscount']),
        startDate: data['StartDate'] as String?,
        accountManagementTeamId: data['AccountManagementTeamId'] as String?,
        brokerId: data['BrokerId'] as String?,
        brokerName: data['BrokerName'] as String?,
        cDFDocumentId: data['CDF_DocumentId'] as String?,
        clientId: data['ClientId'] as String?,
        enquiryDocumentId: data['Enquiry_DocumentId'] as String?,
        filledApplicationId: data['Filled_ApplicationId'] as String?,
        generatorId: data['GeneratorId'] as String?,
        generatorName: data['GeneratorName'] as String?,
        locationId: data['LocationId'] as String?,
        policyStatusId: data['PolicyStatusId'] as String?,
        policyStatusName: data['PolicyStatusName'] as String?,
        premiumCurrencyId: data['PremiumCurrencyId'] as String?,
        premiumCurrencyName: data['PremiumCurrencyName'] as String?,
        productId: data['ProductId'] as String?,
        productTypeId: data['ProductTypeId'] as String?,
        productTypeName: data['ProductTypeName'] as String?,
        accountSupervisorId: data['AccountSupervisorId'] as String?,
        payFrequencyId: data['PayFrequencyId'] as String?,
        payFrequency: data['PayFrequency'] as String?,
        renewalPolicyId: data['RenewalPolicyId'] as String?,
        lapsedDate: data['LapsedDate'] as String?,
        squanderDate: data['SquanderDate'] as String?,
        businessUnitId: data['BusinessUnitId'] as String?,
        subPolicyCount: castToType<int>(data['SubPolicyCount']),
        accountOpenDate: data['AccountOpenDate'] as String?,
        paymentType: data['PaymentType'] as String?,
        locationName: data['LocationName'] as String?,
        clientID: data['ClientID'] as String?,
      );

  static PolicyModelStruct? maybeFromMap(dynamic data) => data is Map
      ? PolicyModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'BrokerCommissionFrequency': _brokerCommissionFrequency,
        'BrokerCommissionPremium': _brokerCommissionPremium,
        'CommissionRate': _commissionRate,
        'CreatedBy': _createdBy,
        'CreatedDate': _createdDate,
        'EndDate': _endDate,
        'GrossPremium': _grossPremium,
        'InitialPremiumPaid': _initialPremiumPaid,
        'IsActive': _isActive,
        'IsRenewal': _isRenewal,
        'ModifiedDate': _modifiedDate,
        'ProductPremium': _productPremium,
        'PolicyReference': _policyReference,
        'RenewalFlagID': _renewalFlagID,
        'SaleDiscount': _saleDiscount,
        'StartDate': _startDate,
        'AccountManagementTeamId': _accountManagementTeamId,
        'BrokerId': _brokerId,
        'BrokerName': _brokerName,
        'CDF_DocumentId': _cDFDocumentId,
        'ClientId': _clientId,
        'Enquiry_DocumentId': _enquiryDocumentId,
        'Filled_ApplicationId': _filledApplicationId,
        'GeneratorId': _generatorId,
        'GeneratorName': _generatorName,
        'LocationId': _locationId,
        'PolicyStatusId': _policyStatusId,
        'PolicyStatusName': _policyStatusName,
        'PremiumCurrencyId': _premiumCurrencyId,
        'PremiumCurrencyName': _premiumCurrencyName,
        'ProductId': _productId,
        'ProductTypeId': _productTypeId,
        'ProductTypeName': _productTypeName,
        'AccountSupervisorId': _accountSupervisorId,
        'PayFrequencyId': _payFrequencyId,
        'PayFrequency': _payFrequency,
        'RenewalPolicyId': _renewalPolicyId,
        'LapsedDate': _lapsedDate,
        'SquanderDate': _squanderDate,
        'BusinessUnitId': _businessUnitId,
        'SubPolicyCount': _subPolicyCount,
        'AccountOpenDate': _accountOpenDate,
        'PaymentType': _paymentType,
        'LocationName': _locationName,
        'ClientID': _clientID,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'BrokerCommissionFrequency': serializeParam(
          _brokerCommissionFrequency,
          ParamType.int,
        ),
        'BrokerCommissionPremium': serializeParam(
          _brokerCommissionPremium,
          ParamType.double,
        ),
        'CommissionRate': serializeParam(
          _commissionRate,
          ParamType.double,
        ),
        'CreatedBy': serializeParam(
          _createdBy,
          ParamType.String,
        ),
        'CreatedDate': serializeParam(
          _createdDate,
          ParamType.String,
        ),
        'EndDate': serializeParam(
          _endDate,
          ParamType.String,
        ),
        'GrossPremium': serializeParam(
          _grossPremium,
          ParamType.double,
        ),
        'InitialPremiumPaid': serializeParam(
          _initialPremiumPaid,
          ParamType.bool,
        ),
        'IsActive': serializeParam(
          _isActive,
          ParamType.bool,
        ),
        'IsRenewal': serializeParam(
          _isRenewal,
          ParamType.bool,
        ),
        'ModifiedDate': serializeParam(
          _modifiedDate,
          ParamType.String,
        ),
        'ProductPremium': serializeParam(
          _productPremium,
          ParamType.double,
        ),
        'PolicyReference': serializeParam(
          _policyReference,
          ParamType.String,
        ),
        'RenewalFlagID': serializeParam(
          _renewalFlagID,
          ParamType.String,
        ),
        'SaleDiscount': serializeParam(
          _saleDiscount,
          ParamType.int,
        ),
        'StartDate': serializeParam(
          _startDate,
          ParamType.String,
        ),
        'AccountManagementTeamId': serializeParam(
          _accountManagementTeamId,
          ParamType.String,
        ),
        'BrokerId': serializeParam(
          _brokerId,
          ParamType.String,
        ),
        'BrokerName': serializeParam(
          _brokerName,
          ParamType.String,
        ),
        'CDF_DocumentId': serializeParam(
          _cDFDocumentId,
          ParamType.String,
        ),
        'ClientId': serializeParam(
          _clientId,
          ParamType.String,
        ),
        'Enquiry_DocumentId': serializeParam(
          _enquiryDocumentId,
          ParamType.String,
        ),
        'Filled_ApplicationId': serializeParam(
          _filledApplicationId,
          ParamType.String,
        ),
        'GeneratorId': serializeParam(
          _generatorId,
          ParamType.String,
        ),
        'GeneratorName': serializeParam(
          _generatorName,
          ParamType.String,
        ),
        'LocationId': serializeParam(
          _locationId,
          ParamType.String,
        ),
        'PolicyStatusId': serializeParam(
          _policyStatusId,
          ParamType.String,
        ),
        'PolicyStatusName': serializeParam(
          _policyStatusName,
          ParamType.String,
        ),
        'PremiumCurrencyId': serializeParam(
          _premiumCurrencyId,
          ParamType.String,
        ),
        'PremiumCurrencyName': serializeParam(
          _premiumCurrencyName,
          ParamType.String,
        ),
        'ProductId': serializeParam(
          _productId,
          ParamType.String,
        ),
        'ProductTypeId': serializeParam(
          _productTypeId,
          ParamType.String,
        ),
        'ProductTypeName': serializeParam(
          _productTypeName,
          ParamType.String,
        ),
        'AccountSupervisorId': serializeParam(
          _accountSupervisorId,
          ParamType.String,
        ),
        'PayFrequencyId': serializeParam(
          _payFrequencyId,
          ParamType.String,
        ),
        'PayFrequency': serializeParam(
          _payFrequency,
          ParamType.String,
        ),
        'RenewalPolicyId': serializeParam(
          _renewalPolicyId,
          ParamType.String,
        ),
        'LapsedDate': serializeParam(
          _lapsedDate,
          ParamType.String,
        ),
        'SquanderDate': serializeParam(
          _squanderDate,
          ParamType.String,
        ),
        'BusinessUnitId': serializeParam(
          _businessUnitId,
          ParamType.String,
        ),
        'SubPolicyCount': serializeParam(
          _subPolicyCount,
          ParamType.int,
        ),
        'AccountOpenDate': serializeParam(
          _accountOpenDate,
          ParamType.String,
        ),
        'PaymentType': serializeParam(
          _paymentType,
          ParamType.String,
        ),
        'LocationName': serializeParam(
          _locationName,
          ParamType.String,
        ),
        'ClientID': serializeParam(
          _clientID,
          ParamType.String,
        ),
      }.withoutNulls;

  static PolicyModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      PolicyModelStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        brokerCommissionFrequency: deserializeParam(
          data['BrokerCommissionFrequency'],
          ParamType.int,
          false,
        ),
        brokerCommissionPremium: deserializeParam(
          data['BrokerCommissionPremium'],
          ParamType.double,
          false,
        ),
        commissionRate: deserializeParam(
          data['CommissionRate'],
          ParamType.double,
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
        endDate: deserializeParam(
          data['EndDate'],
          ParamType.String,
          false,
        ),
        grossPremium: deserializeParam(
          data['GrossPremium'],
          ParamType.double,
          false,
        ),
        initialPremiumPaid: deserializeParam(
          data['InitialPremiumPaid'],
          ParamType.bool,
          false,
        ),
        isActive: deserializeParam(
          data['IsActive'],
          ParamType.bool,
          false,
        ),
        isRenewal: deserializeParam(
          data['IsRenewal'],
          ParamType.bool,
          false,
        ),
        modifiedDate: deserializeParam(
          data['ModifiedDate'],
          ParamType.String,
          false,
        ),
        productPremium: deserializeParam(
          data['ProductPremium'],
          ParamType.double,
          false,
        ),
        policyReference: deserializeParam(
          data['PolicyReference'],
          ParamType.String,
          false,
        ),
        renewalFlagID: deserializeParam(
          data['RenewalFlagID'],
          ParamType.String,
          false,
        ),
        saleDiscount: deserializeParam(
          data['SaleDiscount'],
          ParamType.int,
          false,
        ),
        startDate: deserializeParam(
          data['StartDate'],
          ParamType.String,
          false,
        ),
        accountManagementTeamId: deserializeParam(
          data['AccountManagementTeamId'],
          ParamType.String,
          false,
        ),
        brokerId: deserializeParam(
          data['BrokerId'],
          ParamType.String,
          false,
        ),
        brokerName: deserializeParam(
          data['BrokerName'],
          ParamType.String,
          false,
        ),
        cDFDocumentId: deserializeParam(
          data['CDF_DocumentId'],
          ParamType.String,
          false,
        ),
        clientId: deserializeParam(
          data['ClientId'],
          ParamType.String,
          false,
        ),
        enquiryDocumentId: deserializeParam(
          data['Enquiry_DocumentId'],
          ParamType.String,
          false,
        ),
        filledApplicationId: deserializeParam(
          data['Filled_ApplicationId'],
          ParamType.String,
          false,
        ),
        generatorId: deserializeParam(
          data['GeneratorId'],
          ParamType.String,
          false,
        ),
        generatorName: deserializeParam(
          data['GeneratorName'],
          ParamType.String,
          false,
        ),
        locationId: deserializeParam(
          data['LocationId'],
          ParamType.String,
          false,
        ),
        policyStatusId: deserializeParam(
          data['PolicyStatusId'],
          ParamType.String,
          false,
        ),
        policyStatusName: deserializeParam(
          data['PolicyStatusName'],
          ParamType.String,
          false,
        ),
        premiumCurrencyId: deserializeParam(
          data['PremiumCurrencyId'],
          ParamType.String,
          false,
        ),
        premiumCurrencyName: deserializeParam(
          data['PremiumCurrencyName'],
          ParamType.String,
          false,
        ),
        productId: deserializeParam(
          data['ProductId'],
          ParamType.String,
          false,
        ),
        productTypeId: deserializeParam(
          data['ProductTypeId'],
          ParamType.String,
          false,
        ),
        productTypeName: deserializeParam(
          data['ProductTypeName'],
          ParamType.String,
          false,
        ),
        accountSupervisorId: deserializeParam(
          data['AccountSupervisorId'],
          ParamType.String,
          false,
        ),
        payFrequencyId: deserializeParam(
          data['PayFrequencyId'],
          ParamType.String,
          false,
        ),
        payFrequency: deserializeParam(
          data['PayFrequency'],
          ParamType.String,
          false,
        ),
        renewalPolicyId: deserializeParam(
          data['RenewalPolicyId'],
          ParamType.String,
          false,
        ),
        lapsedDate: deserializeParam(
          data['LapsedDate'],
          ParamType.String,
          false,
        ),
        squanderDate: deserializeParam(
          data['SquanderDate'],
          ParamType.String,
          false,
        ),
        businessUnitId: deserializeParam(
          data['BusinessUnitId'],
          ParamType.String,
          false,
        ),
        subPolicyCount: deserializeParam(
          data['SubPolicyCount'],
          ParamType.int,
          false,
        ),
        accountOpenDate: deserializeParam(
          data['AccountOpenDate'],
          ParamType.String,
          false,
        ),
        paymentType: deserializeParam(
          data['PaymentType'],
          ParamType.String,
          false,
        ),
        locationName: deserializeParam(
          data['LocationName'],
          ParamType.String,
          false,
        ),
        clientID: deserializeParam(
          data['ClientID'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PolicyModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PolicyModelStruct &&
        id == other.id &&
        brokerCommissionFrequency == other.brokerCommissionFrequency &&
        brokerCommissionPremium == other.brokerCommissionPremium &&
        commissionRate == other.commissionRate &&
        createdBy == other.createdBy &&
        createdDate == other.createdDate &&
        endDate == other.endDate &&
        grossPremium == other.grossPremium &&
        initialPremiumPaid == other.initialPremiumPaid &&
        isActive == other.isActive &&
        isRenewal == other.isRenewal &&
        modifiedDate == other.modifiedDate &&
        productPremium == other.productPremium &&
        policyReference == other.policyReference &&
        renewalFlagID == other.renewalFlagID &&
        saleDiscount == other.saleDiscount &&
        startDate == other.startDate &&
        accountManagementTeamId == other.accountManagementTeamId &&
        brokerId == other.brokerId &&
        brokerName == other.brokerName &&
        cDFDocumentId == other.cDFDocumentId &&
        clientId == other.clientId &&
        enquiryDocumentId == other.enquiryDocumentId &&
        filledApplicationId == other.filledApplicationId &&
        generatorId == other.generatorId &&
        generatorName == other.generatorName &&
        locationId == other.locationId &&
        policyStatusId == other.policyStatusId &&
        policyStatusName == other.policyStatusName &&
        premiumCurrencyId == other.premiumCurrencyId &&
        premiumCurrencyName == other.premiumCurrencyName &&
        productId == other.productId &&
        productTypeId == other.productTypeId &&
        productTypeName == other.productTypeName &&
        accountSupervisorId == other.accountSupervisorId &&
        payFrequencyId == other.payFrequencyId &&
        payFrequency == other.payFrequency &&
        renewalPolicyId == other.renewalPolicyId &&
        lapsedDate == other.lapsedDate &&
        squanderDate == other.squanderDate &&
        businessUnitId == other.businessUnitId &&
        subPolicyCount == other.subPolicyCount &&
        accountOpenDate == other.accountOpenDate &&
        paymentType == other.paymentType &&
        locationName == other.locationName &&
        clientID == other.clientID;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        brokerCommissionFrequency,
        brokerCommissionPremium,
        commissionRate,
        createdBy,
        createdDate,
        endDate,
        grossPremium,
        initialPremiumPaid,
        isActive,
        isRenewal,
        modifiedDate,
        productPremium,
        policyReference,
        renewalFlagID,
        saleDiscount,
        startDate,
        accountManagementTeamId,
        brokerId,
        brokerName,
        cDFDocumentId,
        clientId,
        enquiryDocumentId,
        filledApplicationId,
        generatorId,
        generatorName,
        locationId,
        policyStatusId,
        policyStatusName,
        premiumCurrencyId,
        premiumCurrencyName,
        productId,
        productTypeId,
        productTypeName,
        accountSupervisorId,
        payFrequencyId,
        payFrequency,
        renewalPolicyId,
        lapsedDate,
        squanderDate,
        businessUnitId,
        subPolicyCount,
        accountOpenDate,
        paymentType,
        locationName,
        clientID
      ]);
}

PolicyModelStruct createPolicyModelStruct({
  String? id,
  int? brokerCommissionFrequency,
  double? brokerCommissionPremium,
  double? commissionRate,
  String? createdBy,
  String? createdDate,
  String? endDate,
  double? grossPremium,
  bool? initialPremiumPaid,
  bool? isActive,
  bool? isRenewal,
  String? modifiedDate,
  double? productPremium,
  String? policyReference,
  String? renewalFlagID,
  int? saleDiscount,
  String? startDate,
  String? accountManagementTeamId,
  String? brokerId,
  String? brokerName,
  String? cDFDocumentId,
  String? clientId,
  String? enquiryDocumentId,
  String? filledApplicationId,
  String? generatorId,
  String? generatorName,
  String? locationId,
  String? policyStatusId,
  String? policyStatusName,
  String? premiumCurrencyId,
  String? premiumCurrencyName,
  String? productId,
  String? productTypeId,
  String? productTypeName,
  String? accountSupervisorId,
  String? payFrequencyId,
  String? payFrequency,
  String? renewalPolicyId,
  String? lapsedDate,
  String? squanderDate,
  String? businessUnitId,
  int? subPolicyCount,
  String? accountOpenDate,
  String? paymentType,
  String? locationName,
  String? clientID,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PolicyModelStruct(
      id: id,
      brokerCommissionFrequency: brokerCommissionFrequency,
      brokerCommissionPremium: brokerCommissionPremium,
      commissionRate: commissionRate,
      createdBy: createdBy,
      createdDate: createdDate,
      endDate: endDate,
      grossPremium: grossPremium,
      initialPremiumPaid: initialPremiumPaid,
      isActive: isActive,
      isRenewal: isRenewal,
      modifiedDate: modifiedDate,
      productPremium: productPremium,
      policyReference: policyReference,
      renewalFlagID: renewalFlagID,
      saleDiscount: saleDiscount,
      startDate: startDate,
      accountManagementTeamId: accountManagementTeamId,
      brokerId: brokerId,
      brokerName: brokerName,
      cDFDocumentId: cDFDocumentId,
      clientId: clientId,
      enquiryDocumentId: enquiryDocumentId,
      filledApplicationId: filledApplicationId,
      generatorId: generatorId,
      generatorName: generatorName,
      locationId: locationId,
      policyStatusId: policyStatusId,
      policyStatusName: policyStatusName,
      premiumCurrencyId: premiumCurrencyId,
      premiumCurrencyName: premiumCurrencyName,
      productId: productId,
      productTypeId: productTypeId,
      productTypeName: productTypeName,
      accountSupervisorId: accountSupervisorId,
      payFrequencyId: payFrequencyId,
      payFrequency: payFrequency,
      renewalPolicyId: renewalPolicyId,
      lapsedDate: lapsedDate,
      squanderDate: squanderDate,
      businessUnitId: businessUnitId,
      subPolicyCount: subPolicyCount,
      accountOpenDate: accountOpenDate,
      paymentType: paymentType,
      locationName: locationName,
      clientID: clientID,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PolicyModelStruct? updatePolicyModelStruct(
  PolicyModelStruct? policyModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    policyModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPolicyModelStructData(
  Map<String, dynamic> firestoreData,
  PolicyModelStruct? policyModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (policyModel == null) {
    return;
  }
  if (policyModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && policyModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final policyModelData =
      getPolicyModelFirestoreData(policyModel, forFieldValue);
  final nestedData =
      policyModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = policyModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPolicyModelFirestoreData(
  PolicyModelStruct? policyModel, [
  bool forFieldValue = false,
]) {
  if (policyModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(policyModel.toMap());

  // Add any Firestore field values
  mapToFirestore(policyModel.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPolicyModelListFirestoreData(
  List<PolicyModelStruct>? policyModels,
) =>
    policyModels?.map((e) => getPolicyModelFirestoreData(e, true)).toList() ??
    [];

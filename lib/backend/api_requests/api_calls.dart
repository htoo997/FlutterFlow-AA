import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start AA Mobile Api Group Code

class AAMobileApiGroup {
  static String getBaseUrl({
    String? authToken = '',
    String? baseurl,
  }) {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    return '${baseurl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [authToken]',
  };
  static SignUpCall signUpCall = SignUpCall();
  static SubmitOTPCall submitOTPCall = SubmitOTPCall();
  static SignInCall signInCall = SignInCall();
  static PoliciesCall policiesCall = PoliciesCall();
  static PolicyDetailsCall policyDetailsCall = PolicyDetailsCall();
  static ResendOtpCall resendOtpCall = ResendOtpCall();
  static UpdatePasswordCall updatePasswordCall = UpdatePasswordCall();
  static ProviderDetailsCall providerDetailsCall = ProviderDetailsCall();
  static EnquiryCall enquiryCall = EnquiryCall();
  static PolicySummaryCall policySummaryCall = PolicySummaryCall();
  static RequestProfileUpdateCall requestProfileUpdateCall =
      RequestProfileUpdateCall();
  static RequestAccountDeletionCall requestAccountDeletionCall =
      RequestAccountDeletionCall();
}

class SignUpCall {
  Future<ApiCallResponse> call({
    String? firstname = '',
    String? lastname = '',
    String? email = '',
    String? dob = '',
    String? password = '',
    String? language = 'en',
    String? middlename = '',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    final ffApiRequestBody = '''
{
  "language": "${escapeStringForJson(language)}",
  "firstname": "${escapeStringForJson(firstname)}",
  "lastname": "${escapeStringForJson(lastname)}",
  "email": "${escapeStringForJson(email)}",
  "dob": "${escapeStringForJson(dob)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SignUp',
      apiUrl: '${baseUrl}/api/auth/signup',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SubmitOTPCall {
  Future<ApiCallResponse> call({
    String? otp = '',
    String? secret = '',
    String? language = 'en',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    final ffApiRequestBody = '''
{
  "language": "${escapeStringForJson(language)}",
  "otp": "${escapeStringForJson(otp)}",
  "secret": "${escapeStringForJson(secret)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SubmitOTP',
      apiUrl: '${baseUrl}/api/auth/submitOtp',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SignInCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
    String? language = 'en',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    final ffApiRequestBody = '''
{
  "language": "${escapeStringForJson(language)}",
  "email": "${escapeStringForJson(email)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SignIn',
      apiUrl: '${baseUrl}/api/auth/signin',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? clientID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data.ClientID''',
      ));
  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data.FirstName''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data.LastName''',
      ));
  String? primaryEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data.PrimaryEmail''',
      ));
  String? jwtToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data.jwt_token''',
      ));
  String? birthDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data.BirthDate''',
      ));
}

class PoliciesCall {
  Future<ApiCallResponse> call({
    int? offset = 0,
    int? limit = 0,
    String? generator = '',
    String? status = '',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Policies',
      apiUrl: '${baseUrl}/api/customer/policies',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'offset': offset,
        'limit': limit,
        'generator': generator,
        'status': status,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PolicyDetailsCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'PolicyDetails',
      apiUrl: '${baseUrl}/api/customer/policy',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic policyDetailsJSON(dynamic response) => getJsonField(
        response,
        r'''$.success.data''',
      );
}

class ResendOtpCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? dob = '',
    String? language = 'en',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'ResendOtp',
      apiUrl: '${baseUrl}/api/auth/resend_otp',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'email': email,
        'dob': dob,
        'language': language,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? statusCode(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.error.code''',
      ));
  dynamic data(dynamic response) => getJsonField(
        response,
        r'''$.error.data''',
      );
  String? jwtToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.success.data''',
      ));
}

class UpdatePasswordCall {
  Future<ApiCallResponse> call({
    String? password = '',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    final ffApiRequestBody = '''
{
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdatePassword',
      apiUrl: '${baseUrl}/api/customer/update_password',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ProviderDetailsCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'ProviderDetails',
      apiUrl: '${baseUrl}/api/broker',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic providerDetails(dynamic response) => getJsonField(
        response,
        r'''$.success.data''',
      );
}

class EnquiryCall {
  Future<ApiCallResponse> call({
    String? category = '',
    String? message = '',
    String? jsonData = '',
    String? language = 'en',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    final ffApiRequestBody = '''
{
  "language": "${escapeStringForJson(language)}",
  "category": "${escapeStringForJson(category)}",
  "message": "${escapeStringForJson(message)}",
  "json_data": "${escapeStringForJson(jsonData)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Enquiry',
      apiUrl: '${baseUrl}/api/customer/enquiry',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PolicySummaryCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'PolicySummary',
      apiUrl: '${baseUrl}/api/customer/policy_summary',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RequestProfileUpdateCall {
  Future<ApiCallResponse> call({
    String? category = '',
    String? message = '',
    String? jsonData = '',
    String? language = 'en',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    final ffApiRequestBody = '''
{
  "language": "${escapeStringForJson(language)}",
  "category": "${escapeStringForJson(category)}",
  "message": "${escapeStringForJson(message)}",
  "json_data": "${escapeStringForJson(jsonData)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RequestProfileUpdate',
      apiUrl: '${baseUrl}/api/customer/enquiry',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RequestAccountDeletionCall {
  Future<ApiCallResponse> call({
    String? language = 'en',
    String? authToken = '',
    String? baseurl,
  }) async {
    baseurl ??= FFDevEnvironmentValues().baseurl;
    final baseUrl = AAMobileApiGroup.getBaseUrl(
      authToken: authToken,
      baseurl: baseurl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'RequestAccountDeletion',
      apiUrl: '${baseUrl}/api/customer/request_account_deletion',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End AA Mobile Api Group Code

class GetPushNotificationsCall {
  static Future<ApiCallResponse> call({
    int? page = 1,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetPushNotifications',
      apiUrl:
          'https://us-central1-prod-myaa.cloudfunctions.net/getUserNotifications',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'page': page,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}

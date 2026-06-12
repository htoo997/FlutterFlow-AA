import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/Loading_My_AA_(2).gif',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'Profile': ParameterData.none(),
  'MyPolicies': ParameterData.none(),
  'OTP': (data) async => ParameterData(
        allParams: {
          'secret': getParameter<String>(data, 'secret'),
          'email': getParameter<String>(data, 'email'),
          'changePassword': getParameter<int>(data, 'changePassword'),
        },
      ),
  'SignUp': (data) async => ParameterData(
        allParams: {
          'isInner': getParameter<bool>(data, 'isInner'),
        },
      ),
  'SignIn': ParameterData.none(),
  'PolicyDetails': (data) async => ParameterData(
        allParams: {
          'id': getParameter<String>(data, 'id'),
        },
      ),
  'SplashScreen': ParameterData.none(),
  'Help': ParameterData.none(),
  'BlogList': ParameterData.none(),
  'ProfileDetails': ParameterData.none(),
  'TravelForm': ParameterData.none(),
  'LifeForm': ParameterData.none(),
  'EmployeeBenefitsForm': ParameterData.none(),
  'HealthInsuranceForm': ParameterData.none(),
  'AboutUs': ParameterData.none(),
  'TermsAndConditions': (data) async => ParameterData(
        allParams: {
          'firstName': getParameter<String>(data, 'firstName'),
          'lastName': getParameter<String>(data, 'lastName'),
          'dateOfBirth': getParameter<String>(data, 'dateOfBirth'),
          'email': getParameter<String>(data, 'email'),
          'password': getParameter<String>(data, 'password'),
          'middleName': getParameter<String>(data, 'middleName'),
        },
      ),
  'ForgotPassword': ParameterData.none(),
  'ResetPassword': (data) async => ParameterData(
        allParams: {
          'resetJWT': getParameter<String>(data, 'resetJWT'),
        },
      ),
  'Notification': ParameterData.none(),
  'BlogDetails': (data) async => ParameterData(
        allParams: {
          'blogReference':
              getParameter<DocumentReference>(data, 'blogReference'),
        },
      ),
  'HomeMainPage': ParameterData.none(),
  'EditProfileDetails': ParameterData.none(),
  'GetAQuote': ParameterData.none(),
  'Offers': ParameterData.none(),
  'OfflineMode': ParameterData.none(),
  'RecoveryOTP': (data) async => ParameterData(
        allParams: {
          'secret': getParameter<String>(data, 'secret'),
          'email': getParameter<String>(data, 'email'),
          'dob': getParameter<String>(data, 'dob'),
        },
      ),
  'Upload': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}

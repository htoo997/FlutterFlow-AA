import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _policyList = prefs
              .getStringList('ff_policyList')
              ?.map((x) {
                try {
                  return PolicyModelStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _policyList;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<BlogModelStruct> _blogList = [];
  List<BlogModelStruct> get blogList => _blogList;
  set blogList(List<BlogModelStruct> value) {
    _blogList = value;
  }

  void addToBlogList(BlogModelStruct value) {
    blogList.add(value);
  }

  void removeFromBlogList(BlogModelStruct value) {
    blogList.remove(value);
  }

  void removeAtIndexFromBlogList(int index) {
    blogList.removeAt(index);
  }

  void updateBlogListAtIndex(
    int index,
    BlogModelStruct Function(BlogModelStruct) updateFn,
  ) {
    blogList[index] = updateFn(_blogList[index]);
  }

  void insertAtIndexInBlogList(int index, BlogModelStruct value) {
    blogList.insert(index, value);
  }

  List<NotificationModelStruct> _notificationsList = [];
  List<NotificationModelStruct> get notificationsList => _notificationsList;
  set notificationsList(List<NotificationModelStruct> value) {
    _notificationsList = value;
  }

  void addToNotificationsList(NotificationModelStruct value) {
    notificationsList.add(value);
  }

  void removeFromNotificationsList(NotificationModelStruct value) {
    notificationsList.remove(value);
  }

  void removeAtIndexFromNotificationsList(int index) {
    notificationsList.removeAt(index);
  }

  void updateNotificationsListAtIndex(
    int index,
    NotificationModelStruct Function(NotificationModelStruct) updateFn,
  ) {
    notificationsList[index] = updateFn(_notificationsList[index]);
  }

  void insertAtIndexInNotificationsList(
      int index, NotificationModelStruct value) {
    notificationsList.insert(index, value);
  }

  List<PolicyModelStruct> _policyList = [];
  List<PolicyModelStruct> get policyList => _policyList;
  set policyList(List<PolicyModelStruct> value) {
    _policyList = value;
    prefs.setStringList(
        'ff_policyList', value.map((x) => x.serialize()).toList());
  }

  void addToPolicyList(PolicyModelStruct value) {
    policyList.add(value);
    prefs.setStringList(
        'ff_policyList', _policyList.map((x) => x.serialize()).toList());
  }

  void removeFromPolicyList(PolicyModelStruct value) {
    policyList.remove(value);
    prefs.setStringList(
        'ff_policyList', _policyList.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromPolicyList(int index) {
    policyList.removeAt(index);
    prefs.setStringList(
        'ff_policyList', _policyList.map((x) => x.serialize()).toList());
  }

  void updatePolicyListAtIndex(
    int index,
    PolicyModelStruct Function(PolicyModelStruct) updateFn,
  ) {
    policyList[index] = updateFn(_policyList[index]);
    prefs.setStringList(
        'ff_policyList', _policyList.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInPolicyList(int index, PolicyModelStruct value) {
    policyList.insert(index, value);
    prefs.setStringList(
        'ff_policyList', _policyList.map((x) => x.serialize()).toList());
  }

  List<PolicyModelStruct> _renewalList = [];
  List<PolicyModelStruct> get renewalList => _renewalList;
  set renewalList(List<PolicyModelStruct> value) {
    _renewalList = value;
  }

  void addToRenewalList(PolicyModelStruct value) {
    renewalList.add(value);
  }

  void removeFromRenewalList(PolicyModelStruct value) {
    renewalList.remove(value);
  }

  void removeAtIndexFromRenewalList(int index) {
    renewalList.removeAt(index);
  }

  void updateRenewalListAtIndex(
    int index,
    PolicyModelStruct Function(PolicyModelStruct) updateFn,
  ) {
    renewalList[index] = updateFn(_renewalList[index]);
  }

  void insertAtIndexInRenewalList(int index, PolicyModelStruct value) {
    renewalList.insert(index, value);
  }

  String _policychoicechip = 'Active Policies';
  String get policychoicechip => _policychoicechip;
  set policychoicechip(String value) {
    _policychoicechip = value;
  }

  List<NotificationFireBaseModelStruct> _pushNotificationList = [];
  List<NotificationFireBaseModelStruct> get pushNotificationList =>
      _pushNotificationList;
  set pushNotificationList(List<NotificationFireBaseModelStruct> value) {
    _pushNotificationList = value;
  }

  void addToPushNotificationList(NotificationFireBaseModelStruct value) {
    pushNotificationList.add(value);
  }

  void removeFromPushNotificationList(NotificationFireBaseModelStruct value) {
    pushNotificationList.remove(value);
  }

  void removeAtIndexFromPushNotificationList(int index) {
    pushNotificationList.removeAt(index);
  }

  void updatePushNotificationListAtIndex(
    int index,
    NotificationFireBaseModelStruct Function(NotificationFireBaseModelStruct)
        updateFn,
  ) {
    pushNotificationList[index] = updateFn(_pushNotificationList[index]);
  }

  void insertAtIndexInPushNotificationList(
      int index, NotificationFireBaseModelStruct value) {
    pushNotificationList.insert(index, value);
  }

  List<InsuredStruct> _emptyInsuredList = [];
  List<InsuredStruct> get emptyInsuredList => _emptyInsuredList;
  set emptyInsuredList(List<InsuredStruct> value) {
    _emptyInsuredList = value;
  }

  void addToEmptyInsuredList(InsuredStruct value) {
    emptyInsuredList.add(value);
  }

  void removeFromEmptyInsuredList(InsuredStruct value) {
    emptyInsuredList.remove(value);
  }

  void removeAtIndexFromEmptyInsuredList(int index) {
    emptyInsuredList.removeAt(index);
  }

  void updateEmptyInsuredListAtIndex(
    int index,
    InsuredStruct Function(InsuredStruct) updateFn,
  ) {
    emptyInsuredList[index] = updateFn(_emptyInsuredList[index]);
  }

  void insertAtIndexInEmptyInsuredList(int index, InsuredStruct value) {
    emptyInsuredList.insert(index, value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

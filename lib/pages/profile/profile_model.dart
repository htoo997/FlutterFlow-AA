import '/backend/api_requests/api_calls.dart';
import '/components/footer_navigation/footer_navigation_widget.dart';
import '/components/language_switch_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for LanguageSwitchBar component.
  late LanguageSwitchBarModel languageSwitchBarModel;
  // Stores action output result for [Backend Call - API (RequestAccountDeletion)] action in Container widget.
  ApiCallResponse? apiResultAccDel;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    languageSwitchBarModel =
        createModel(context, () => LanguageSwitchBarModel());
    footerNavigationModel = createModel(context, () => FooterNavigationModel());
  }

  @override
  void dispose() {
    languageSwitchBarModel.dispose();
    footerNavigationModel.dispose();
  }
}

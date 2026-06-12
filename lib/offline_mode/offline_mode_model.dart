import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'offline_mode_widget.dart' show OfflineModeWidget;
import 'package:flutter/material.dart';

class OfflineModeModel extends FlutterFlowModel<OfflineModeWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - checkInternetConnectivity] action in Button widget.
  bool? online;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    footerNavigationModel = createModel(context, () => FooterNavigationModel());
  }

  @override
  void dispose() {
    footerNavigationModel.dispose();
  }
}

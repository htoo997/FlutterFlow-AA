import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'help_widget.dart' show HelpWidget;
import 'package:flutter/material.dart';

class HelpModel extends FlutterFlowModel<HelpWidget> {
  ///  State fields for stateful widgets in this page.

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

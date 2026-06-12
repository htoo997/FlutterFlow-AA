import '/components/footer_navigation/footer_navigation_widget.dart';
import '/components/provider_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'policy_details_widget.dart' show PolicyDetailsWidget;
import 'package:flutter/material.dart';

class PolicyDetailsModel extends FlutterFlowModel<PolicyDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ProviderComponent component.
  late ProviderComponentModel providerComponentModel;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    providerComponentModel =
        createModel(context, () => ProviderComponentModel());
    footerNavigationModel = createModel(context, () => FooterNavigationModel());
  }

  @override
  void dispose() {
    providerComponentModel.dispose();
    footerNavigationModel.dispose();
  }
}

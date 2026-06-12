import '/backend/api_requests/api_calls.dart';
import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'employee_benefits_form_widget.dart' show EmployeeBenefitsFormWidget;
import 'package:flutter/material.dart';

class EmployeeBenefitsFormModel
    extends FlutterFlowModel<EmployeeBenefitsFormWidget> {
  ///  Local state fields for this page.

  int? emptyNumberOfEmployees = 0;

  int? emptyNumberOfSpouses = 0;

  int? emptyNumberOfChildren = 0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Company_Name widget.
  FocusNode? companyNameFocusNode;
  TextEditingController? companyNameTextController;
  String? Function(BuildContext, String?)? companyNameTextControllerValidator;
  String? _companyNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '1rfmolhf' /* Company Name is required */,
      );
    }

    return null;
  }

  // State field(s) for hidden_no_of_spouses widget.
  FocusNode? hiddenNoOfSpousesFocusNode;
  TextEditingController? hiddenNoOfSpousesTextController;
  String? Function(BuildContext, String?)?
      hiddenNoOfSpousesTextControllerValidator;
  String? _hiddenNoOfSpousesTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'u7l59wr9' /* Please Select Number of Spouse... */,
      );
    }

    return null;
  }

  // State field(s) for NumberOfSpouses widget.
  String? numberOfSpousesValue;
  FormFieldController<String>? numberOfSpousesValueController;
  // State field(s) for hidden_no_of_children widget.
  FocusNode? hiddenNoOfChildrenFocusNode;
  TextEditingController? hiddenNoOfChildrenTextController;
  String? Function(BuildContext, String?)?
      hiddenNoOfChildrenTextControllerValidator;
  String? _hiddenNoOfChildrenTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'nr080zmb' /* Please Select Number of Childr... */,
      );
    }

    return null;
  }

  // State field(s) for NumberOfChildren widget.
  String? numberOfChildrenValue;
  FormFieldController<String>? numberOfChildrenValueController;
  // State field(s) for hidden_no_of_employees widget.
  FocusNode? hiddenNoOfEmployeesFocusNode;
  TextEditingController? hiddenNoOfEmployeesTextController;
  String? Function(BuildContext, String?)?
      hiddenNoOfEmployeesTextControllerValidator;
  String? _hiddenNoOfEmployeesTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'g8mm962q' /* Please Select Number of Employ... */,
      );
    }

    return null;
  }

  // State field(s) for Number_of_employees widget.
  String? numberOfEmployeesValue;
  FormFieldController<String>? numberOfEmployeesValueController;
  // Stores action output result for [Backend Call - API (Enquiry)] action in Submit widget.
  ApiCallResponse? apiResultbxm;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    companyNameTextControllerValidator = _companyNameTextControllerValidator;
    hiddenNoOfSpousesTextControllerValidator =
        _hiddenNoOfSpousesTextControllerValidator;
    hiddenNoOfChildrenTextControllerValidator =
        _hiddenNoOfChildrenTextControllerValidator;
    hiddenNoOfEmployeesTextControllerValidator =
        _hiddenNoOfEmployeesTextControllerValidator;
    footerNavigationModel = createModel(context, () => FooterNavigationModel());
  }

  @override
  void dispose() {
    companyNameFocusNode?.dispose();
    companyNameTextController?.dispose();

    hiddenNoOfSpousesFocusNode?.dispose();
    hiddenNoOfSpousesTextController?.dispose();

    hiddenNoOfChildrenFocusNode?.dispose();
    hiddenNoOfChildrenTextController?.dispose();

    hiddenNoOfEmployeesFocusNode?.dispose();
    hiddenNoOfEmployeesTextController?.dispose();

    footerNavigationModel.dispose();
  }
}

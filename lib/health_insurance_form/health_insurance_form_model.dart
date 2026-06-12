import '/backend/api_requests/api_calls.dart';
import '/components/children_drop_down_component_widget.dart';
import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'health_insurance_form_widget.dart' show HealthInsuranceFormWidget;
import 'package:flutter/material.dart';

class HealthInsuranceFormModel
    extends FlutterFlowModel<HealthInsuranceFormWidget> {
  ///  Local state fields for this page.

  int? counter = 0;

  List<String> childrenArray = [];
  void addToChildrenArray(String item) => childrenArray.add(item);
  void removeFromChildrenArray(String item) => childrenArray.remove(item);
  void removeAtIndexFromChildrenArray(int index) =>
      childrenArray.removeAt(index);
  void insertAtIndexInChildrenArray(int index, String item) =>
      childrenArray.insert(index, item);
  void updateChildrenArrayAtIndex(int index, Function(String) updateFn) =>
      childrenArray[index] = updateFn(childrenArray[index]);

  bool childrenFieldsNotMatching = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for First_Name widget.
  FocusNode? firstNameFocusNode;
  TextEditingController? firstNameTextController;
  String? Function(BuildContext, String?)? firstNameTextControllerValidator;
  String? _firstNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '08xy702n' /* FirstName is required */,
      );
    }

    return null;
  }

  // State field(s) for Last_Name widget.
  FocusNode? lastNameFocusNode;
  TextEditingController? lastNameTextController;
  String? Function(BuildContext, String?)? lastNameTextControllerValidator;
  String? _lastNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'klgxrufl' /* LastName is required */,
      );
    }

    return null;
  }

  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '37841ywg' /* PrimaryEmail is required */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for Phone_Number widget.
  FocusNode? phoneNumberFocusNode;
  TextEditingController? phoneNumberTextController;
  String? Function(BuildContext, String?)? phoneNumberTextControllerValidator;
  String? _phoneNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hrx72sbt' /* Phone Number is required */,
      );
    }

    return null;
  }

  // State field(s) for CheckboxGroup widget.
  FormFieldController<List<String>>? checkboxGroupValueController;
  List<String>? get checkboxGroupValues => checkboxGroupValueController?.value;
  set checkboxGroupValues(List<String>? v) =>
      checkboxGroupValueController?.value = v;

  // State field(s) for hidden_spouse_partner_dob widget.
  FocusNode? hiddenSpousePartnerDobFocusNode;
  TextEditingController? hiddenSpousePartnerDobTextController;
  String? Function(BuildContext, String?)?
      hiddenSpousePartnerDobTextControllerValidator;
  DateTime? datePicked;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for CountController widget.
  int? countControllerValue;
  // Models for ChildrenDropDownComponent dynamic component.
  late FlutterFlowDynamicModels<ChildrenDropDownComponentModel>
      childrenDropDownComponentModels;
  // Stores action output result for [Validate Form] action in Submit widget.
  bool? heehe;
  // Stores action output result for [Backend Call - API (Enquiry)] action in Submit widget.
  ApiCallResponse? apiResultHealth;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    firstNameTextControllerValidator = _firstNameTextControllerValidator;
    lastNameTextControllerValidator = _lastNameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    phoneNumberTextControllerValidator = _phoneNumberTextControllerValidator;
    childrenDropDownComponentModels =
        FlutterFlowDynamicModels(() => ChildrenDropDownComponentModel());
    footerNavigationModel = createModel(context, () => FooterNavigationModel());
  }

  @override
  void dispose() {
    firstNameFocusNode?.dispose();
    firstNameTextController?.dispose();

    lastNameFocusNode?.dispose();
    lastNameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    phoneNumberFocusNode?.dispose();
    phoneNumberTextController?.dispose();

    hiddenSpousePartnerDobFocusNode?.dispose();
    hiddenSpousePartnerDobTextController?.dispose();

    childrenDropDownComponentModels.dispose();
    footerNavigationModel.dispose();
  }
}

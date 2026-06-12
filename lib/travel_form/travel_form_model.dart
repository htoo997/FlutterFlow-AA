import '/backend/api_requests/api_calls.dart';
import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'travel_form_widget.dart' show TravelFormWidget;
import 'package:flutter/material.dart';

class TravelFormModel extends FlutterFlowModel<TravelFormWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for First_Name widget.
  FocusNode? firstNameFocusNode;
  TextEditingController? firstNameTextController;
  String? Function(BuildContext, String?)? firstNameTextControllerValidator;
  String? _firstNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'iidvnhui' /* FirstName is required */,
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
        'pasun554' /* LastName is required */,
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
        'sgvpfys9' /* PrimaryEmail is required */,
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
        'k76xgb1d' /* Phone Number is required */,
      );
    }

    return null;
  }

  // State field(s) for hidden_type_of_travel_insurance widget.
  FocusNode? hiddenTypeOfTravelInsuranceFocusNode;
  TextEditingController? hiddenTypeOfTravelInsuranceTextController;
  String? Function(BuildContext, String?)?
      hiddenTypeOfTravelInsuranceTextControllerValidator;
  String? _hiddenTypeOfTravelInsuranceTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'gorx7ta9' /* Please Select Type of Travel I... */,
      );
    }

    return null;
  }

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Backend Call - API (Enquiry)] action in Submit widget.
  ApiCallResponse? apiResultTravel;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    firstNameTextControllerValidator = _firstNameTextControllerValidator;
    lastNameTextControllerValidator = _lastNameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    phoneNumberTextControllerValidator = _phoneNumberTextControllerValidator;
    hiddenTypeOfTravelInsuranceTextControllerValidator =
        _hiddenTypeOfTravelInsuranceTextControllerValidator;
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

    hiddenTypeOfTravelInsuranceFocusNode?.dispose();
    hiddenTypeOfTravelInsuranceTextController?.dispose();

    footerNavigationModel.dispose();
  }
}

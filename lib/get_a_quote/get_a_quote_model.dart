import '/backend/api_requests/api_calls.dart';
import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'get_a_quote_widget.dart' show GetAQuoteWidget;
import 'package:flutter/material.dart';

class GetAQuoteModel extends FlutterFlowModel<GetAQuoteWidget> {
  ///  Local state fields for this page.

  int? counter = 0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for First_Name widget.
  FocusNode? firstNameFocusNode;
  TextEditingController? firstNameTextController;
  String? Function(BuildContext, String?)? firstNameTextControllerValidator;
  String? _firstNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'vaphd7ml' /* FirstName is required */,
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
        '2jhlct1e' /* LastName is required */,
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
        'tr6oihx3' /* Email Address is required */,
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
        'fmog3pik' /* Phone Number is required */,
      );
    }

    return null;
  }

  // State field(s) for hidden_type_of_insurance widget.
  FocusNode? hiddenTypeOfInsuranceFocusNode;
  TextEditingController? hiddenTypeOfInsuranceTextController;
  String? Function(BuildContext, String?)?
      hiddenTypeOfInsuranceTextControllerValidator;
  String? _hiddenTypeOfInsuranceTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'cxjonkh6' /* Please Select Type of Insuranc... */,
      );
    }

    return null;
  }

  // State field(s) for TypeOfInsurance widget.
  String? typeOfInsuranceValue;
  FormFieldController<String>? typeOfInsuranceValueController;
  // State field(s) for hidden_location widget.
  FocusNode? hiddenLocationFocusNode;
  TextEditingController? hiddenLocationTextController;
  String? Function(BuildContext, String?)?
      hiddenLocationTextControllerValidator;
  String? _hiddenLocationTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        's8kou4lb' /* Please Select Location */,
      );
    }

    return null;
  }

  // State field(s) for Location widget.
  String? locationValue;
  FormFieldController<String>? locationValueController;
  // State field(s) for Message widget.
  FocusNode? messageFocusNode;
  TextEditingController? messageTextController;
  String? Function(BuildContext, String?)? messageTextControllerValidator;
  String? _messageTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kvtvds1c' /* Message is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (Enquiry)] action in Submit widget.
  ApiCallResponse? apiResultQuote;
  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    firstNameTextControllerValidator = _firstNameTextControllerValidator;
    lastNameTextControllerValidator = _lastNameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    phoneNumberTextControllerValidator = _phoneNumberTextControllerValidator;
    hiddenTypeOfInsuranceTextControllerValidator =
        _hiddenTypeOfInsuranceTextControllerValidator;
    hiddenLocationTextControllerValidator =
        _hiddenLocationTextControllerValidator;
    messageTextControllerValidator = _messageTextControllerValidator;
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

    hiddenTypeOfInsuranceFocusNode?.dispose();
    hiddenTypeOfInsuranceTextController?.dispose();

    hiddenLocationFocusNode?.dispose();
    hiddenLocationTextController?.dispose();

    messageFocusNode?.dispose();
    messageTextController?.dispose();

    footerNavigationModel.dispose();
  }
}

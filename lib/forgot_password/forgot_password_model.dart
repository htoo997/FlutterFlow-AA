import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'forgot_password_widget.dart' show ForgotPasswordWidget;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ForgotPasswordModel extends FlutterFlowModel<ForgotPasswordWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '6gncyxx4' /* Enter valid email address */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'yz1jhs74' /* Please enter valid email addre... */,
      );
    }
    return null;
  }

  // State field(s) for hidden_dob widget.
  FocusNode? hiddenDobFocusNode;
  TextEditingController? hiddenDobTextController;
  String? Function(BuildContext, String?)? hiddenDobTextControllerValidator;
  String? _hiddenDobTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'eubt5mmb' /* Please select date of birth */,
      );
    }

    return null;
  }

  DateTime? datePicked;
  // Stores action output result for [Backend Call - API (ResendOtp)] action in Button widget.
  ApiCallResponse? apiResultResendOTP;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    hiddenDobTextControllerValidator = _hiddenDobTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    hiddenDobFocusNode?.dispose();
    hiddenDobTextController?.dispose();
  }
}

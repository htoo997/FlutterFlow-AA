import '/components/language_switch_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sign_up_widget.dart' show SignUpWidget;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SignUpModel extends FlutterFlowModel<SignUpWidget> {
  ///  Local state fields for this page.

  dynamic apiResponse;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for LanguageSwitchBar component.
  late LanguageSwitchBarModel languageSwitchBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'zjrg339o' /* First Name is required */,
      );
    }

    return null;
  }

  // State field(s) for MiddleNameField widget.
  FocusNode? middleNameFieldFocusNode;
  TextEditingController? middleNameFieldTextController;
  String? Function(BuildContext, String?)?
      middleNameFieldTextControllerValidator;
  String? _middleNameFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9wah07nf' /* Last Name is required */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  String? _textController4Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'pks1igm5' /* Email is required */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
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
        'e4gxpxw6' /* Date of Birth is required */,
      );
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController6;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? textController6Validator;
  String? _textController6Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'qv8fbv5f' /* Password is required */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    languageSwitchBarModel =
        createModel(context, () => LanguageSwitchBarModel());
    textController1Validator = _textController1Validator;
    middleNameFieldTextControllerValidator =
        _middleNameFieldTextControllerValidator;
    textController4Validator = _textController4Validator;
    hiddenDobTextControllerValidator = _hiddenDobTextControllerValidator;
    passwordVisibility = false;
    textController6Validator = _textController6Validator;
  }

  @override
  void dispose() {
    languageSwitchBarModel.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    middleNameFieldFocusNode?.dispose();
    middleNameFieldTextController?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    textFieldFocusNode3?.dispose();
    textController4?.dispose();

    hiddenDobFocusNode?.dispose();
    hiddenDobTextController?.dispose();

    textFieldFocusNode4?.dispose();
    textController6?.dispose();
  }
}

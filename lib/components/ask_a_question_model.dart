import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ask_a_question_widget.dart' show AskAQuestionWidget;
import 'package:flutter/material.dart';

class AskAQuestionModel extends FlutterFlowModel<AskAQuestionWidget> {
  ///  Local state fields for this component.

  int? loading = 0;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for AskAQuestion widget.
  FocusNode? askAQuestionFocusNode;
  TextEditingController? askAQuestionTextController;
  String? Function(BuildContext, String?)? askAQuestionTextControllerValidator;
  String? _askAQuestionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'z5q69a9s' /* question field is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (Enquiry)] action in IconButton widget.
  ApiCallResponse? apiResultEnquiry;

  @override
  void initState(BuildContext context) {
    askAQuestionTextControllerValidator = _askAQuestionTextControllerValidator;
  }

  @override
  void dispose() {
    askAQuestionFocusNode?.dispose();
    askAQuestionTextController?.dispose();
  }
}

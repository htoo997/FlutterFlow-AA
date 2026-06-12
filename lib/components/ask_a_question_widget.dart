import '/backend/api_requests/api_calls.dart';
import '/components/custom_dialog1/custom_dialog1_widget.dart';
import '/components/custom_dialog2/custom_dialog2_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ask_a_question_model.dart';
export 'ask_a_question_model.dart';

class AskAQuestionWidget extends StatefulWidget {
  const AskAQuestionWidget({
    super.key,
    this.parameter1,
  });

  final int? parameter1;

  @override
  State<AskAQuestionWidget> createState() => _AskAQuestionWidgetState();
}

class _AskAQuestionWidgetState extends State<AskAQuestionWidget> {
  late AskAQuestionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AskAQuestionModel());

    _model.askAQuestionTextController ??= TextEditingController();
    _model.askAQuestionFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _model.formKey,
      autovalidateMode: AutovalidateMode.disabled,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
              child: Container(
                width: 200.0,
                child: TextFormField(
                  controller: _model.askAQuestionTextController,
                  focusNode: _model.askAQuestionFocusNode,
                  autofocus: false,
                  textInputAction: TextInputAction.send,
                  readOnly: _model.loading == 1,
                  obscureText: false,
                  decoration: InputDecoration(
                    isDense: true,
                    labelStyle:
                        FlutterFlowTheme.of(context).labelMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontStyle,
                            ),
                    hintText: FFLocalizations.of(context).getText(
                      'q73zviwm' /* Type your question here... */,
                    ),
                    hintStyle:
                        FlutterFlowTheme.of(context).labelMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontStyle,
                            ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).primary,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).error,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).error,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    filled: true,
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                  textAlign: TextAlign.start,
                  maxLines: 6,
                  keyboardType: TextInputType.multiline,
                  cursorColor: FlutterFlowTheme.of(context).primaryText,
                  validator: _model.askAQuestionTextControllerValidator
                      .asValidator(context),
                ),
              ),
            ),
          ),
          Stack(
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Builder(
                      builder: (context) => FlutterFlowIconButton(
                        borderRadius: 8.0,
                        buttonSize: 50.0,
                        icon: FaIcon(
                          FontAwesomeIcons.solidPaperPlane,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 35.0,
                        ),
                        showLoadingIndicator: _model.loading == 1,
                        onPressed: () async {
                          var _shouldSetState = false;
                          if (_model.formKey.currentState == null ||
                              !_model.formKey.currentState!.validate()) {
                            return;
                          }
                          _model.loading = 1;
                          safeSetState(() {});
                          _model.apiResultEnquiry =
                              await AAMobileApiGroup.enquiryCall.call(
                            category: 'General',
                            message: _model.askAQuestionTextController.text,
                            jsonData: '',
                            language: FFLocalizations.of(context).languageCode,
                          );

                          _shouldSetState = true;
                          if ((_model.apiResultEnquiry?.succeeded ?? true)) {
                            _model.loading = 0;
                            safeSetState(() {});
                            await showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return Dialog(
                                  elevation: 0,
                                  insetPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  alignment: AlignmentDirectional(0.0, 0.0)
                                      .resolve(Directionality.of(context)),
                                  child: CustomDialog1Widget(
                                    jsonParam: <String, dynamic>{
                                      'msg': getJsonField(
                                        (_model.apiResultEnquiry?.jsonBody ??
                                            ''),
                                        r'''$.success.data.message''',
                                      ),
                                    },
                                    title: getJsonField(
                                      (_model.apiResultEnquiry?.jsonBody ?? ''),
                                      r'''$.success.data.title''',
                                    ).toString(),
                                    onTapOk: () async {
                                      Navigator.pop(context);
                                    },
                                  ),
                                );
                              },
                            );

                            safeSetState(() {
                              _model.askAQuestionTextController?.clear();
                            });
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          } else {
                            await showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return Dialog(
                                  elevation: 0,
                                  insetPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  alignment: AlignmentDirectional(0.0, 0.0)
                                      .resolve(Directionality.of(context)),
                                  child: CustomDialog2Widget(
                                    jsonParam: <String, dynamic>{
                                      'msg':
                                          'Something went wrong while sending enquiry.',
                                    },
                                    title: 'Sorry!',
                                    onTapOk: () async {
                                      Navigator.pop(context);
                                    },
                                  ),
                                );
                              },
                            );

                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

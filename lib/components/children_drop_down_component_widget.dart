import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'children_drop_down_component_model.dart';
export 'children_drop_down_component_model.dart';

class ChildrenDropDownComponentWidget extends StatefulWidget {
  const ChildrenDropDownComponentWidget({
    super.key,
    required this.index,
    required this.onselect,
  });

  final String? index;
  final Future Function()? onselect;

  @override
  State<ChildrenDropDownComponentWidget> createState() =>
      _ChildrenDropDownComponentWidgetState();
}

class _ChildrenDropDownComponentWidgetState
    extends State<ChildrenDropDownComponentWidget> {
  late ChildrenDropDownComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildrenDropDownComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterFlowDropDown<String>(
      controller: _model.dropDownValueController ??=
          FormFieldController<String>(null),
      options: [
        FFLocalizations.of(context).getText(
          'ng2r0vrq' /* 0 */,
        ),
        FFLocalizations.of(context).getText(
          '1i7b5erw' /* 1 */,
        ),
        FFLocalizations.of(context).getText(
          'atnlftc8' /* 2 */,
        ),
        FFLocalizations.of(context).getText(
          '0l1bthcr' /* 3 */,
        ),
        FFLocalizations.of(context).getText(
          'plaq19e3' /* 4 */,
        ),
        FFLocalizations.of(context).getText(
          'f0eij5sj' /* 5 */,
        ),
        FFLocalizations.of(context).getText(
          'mxk81lgy' /* 6 */,
        ),
        FFLocalizations.of(context).getText(
          'kgwknuk3' /* 7 */,
        ),
        FFLocalizations.of(context).getText(
          'z0ge5sha' /* 8 */,
        ),
        FFLocalizations.of(context).getText(
          'uday1hxq' /* 9 */,
        ),
        FFLocalizations.of(context).getText(
          'alm82yx9' /* 10 */,
        ),
        FFLocalizations.of(context).getText(
          'kodqr2y4' /* 11 */,
        ),
        FFLocalizations.of(context).getText(
          'c2gq53ws' /* 12 */,
        ),
        FFLocalizations.of(context).getText(
          'cn0w4qhb' /* 13 */,
        ),
        FFLocalizations.of(context).getText(
          'q6sm2hi9' /* 14 */,
        ),
        FFLocalizations.of(context).getText(
          '3tmrc138' /* 15 */,
        ),
        FFLocalizations.of(context).getText(
          'cmyhd11y' /* 16 */,
        ),
        FFLocalizations.of(context).getText(
          '6n3y8tul' /* 17 */,
        ),
        FFLocalizations.of(context).getText(
          'cbqsm93t' /* 18 */,
        )
      ],
      onChanged: (val) async {
        safeSetState(() => _model.dropDownValue = val);
        await widget.onselect?.call();
      },
      width: 410.0,
      height: 45.0,
      searchHintTextStyle: FlutterFlowTheme.of(context).labelMedium.override(
            font: GoogleFonts.inter(
              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
            ),
            letterSpacing: 0.0,
            fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
            fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
          ),
      searchTextStyle: FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.inter(
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
            letterSpacing: 0.0,
            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
          ),
      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.inter(
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
            letterSpacing: 0.0,
            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
          ),
      hintText: 'Child ${widget.index} Age',
      searchHintText: FFLocalizations.of(context).getText(
        't8dqpiom' /* Search... */,
      ),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: FlutterFlowTheme.of(context).secondaryText,
        size: 24.0,
      ),
      elevation: 2.0,
      borderColor: FlutterFlowTheme.of(context).alternate,
      borderWidth: 2.0,
      borderRadius: 12.0,
      margin: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
      hidesUnderline: true,
      isOverButton: false,
      isSearchable: true,
      isMultiSelect: false,
    );
  }
}

import '/components/bottom_sheet_language_selector_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'language_switch_bar_model.dart';
export 'language_switch_bar_model.dart';

class LanguageSwitchBarWidget extends StatefulWidget {
  const LanguageSwitchBarWidget({super.key});

  @override
  State<LanguageSwitchBarWidget> createState() =>
      _LanguageSwitchBarWidgetState();
}

class _LanguageSwitchBarWidgetState extends State<LanguageSwitchBarWidget> {
  late LanguageSwitchBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LanguageSwitchBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await showModalBottomSheet(
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              enableDrag: false,
              context: context,
              builder: (context) {
                return Padding(
                  padding: MediaQuery.viewInsetsOf(context),
                  child: BottomSheetLanguageSelectorWidget(),
                );
              },
            ).then((value) => safeSetState(() {}));
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: Color(0xFFACAFB4),
                width: 1.0,
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 5.0, 8.0, 5.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    valueOrDefault<String>(
                      () {
                        if (FFLocalizations.of(context).languageCode == 'en') {
                          return 'English';
                        } else if (FFLocalizations.of(context).languageCode ==
                            'de') {
                          return 'Deutsch';
                        } else if (FFLocalizations.of(context).languageCode ==
                            'nl') {
                          return 'Nederlands';
                        } else if (FFLocalizations.of(context).languageCode ==
                            'th') {
                          return 'ภาษาไทย';
                        } else {
                          return FFLocalizations.of(context).languageCode;
                        }
                      }(),
                      'en',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                  if (FFLocalizations.of(context).languageCode == 'en')
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: SvgPicture.asset(
                        'assets/images/gb.svg',
                        width: 25.0,
                        height: 25.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  if (FFLocalizations.of(context).languageCode == 'de')
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: SvgPicture.asset(
                        'assets/images/de.svg',
                        width: 25.0,
                        height: 25.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  if (FFLocalizations.of(context).languageCode == 'nl')
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: SvgPicture.asset(
                        'assets/images/nl.svg',
                        width: 25.0,
                        height: 25.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  if (FFLocalizations.of(context).languageCode == 'th')
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: SvgPicture.asset(
                        'assets/images/th.svg',
                        width: 25.0,
                        height: 25.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                ].divide(SizedBox(width: 5.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

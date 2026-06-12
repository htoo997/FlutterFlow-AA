import '/backend/api_requests/api_calls.dart';
import '/components/footer_navigation/footer_navigation_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_main_page_widget.dart' show HomeMainPageWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomeMainPageModel extends FlutterFlowModel<HomeMainPageWidget> {
  ///  Local state fields for this page.

  int? loadingRenewalBlock = 1;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for ListView widget.
  ScrollController? listViewController1;
  // Stores action output result for [Backend Call - API (Enquiry)] action in Button widget.
  ApiCallResponse? apiResultRenewalEnquiry;
  // State field(s) for ListView widget.
  ScrollController? listViewController2;
  // State field(s) for AskAQuestion widget.
  FocusNode? askAQuestionFocusNode;
  TextEditingController? askAQuestionTextController;
  String? Function(BuildContext, String?)? askAQuestionTextControllerValidator;
  String? _askAQuestionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'piqpxrfa' /* question field is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (Enquiry)] action in IconButton widget.
  ApiCallResponse? apiResultEnquiry;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  // Model for FooterNavigation component.
  late FooterNavigationModel footerNavigationModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    listViewController1 = ScrollController();
    listViewController2 = ScrollController();
    askAQuestionTextControllerValidator = _askAQuestionTextControllerValidator;
    footerNavigationModel = createModel(context, () => FooterNavigationModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    listViewController1?.dispose();
    listViewController2?.dispose();
    askAQuestionFocusNode?.dispose();
    askAQuestionTextController?.dispose();

    footerNavigationModel.dispose();
  }
}

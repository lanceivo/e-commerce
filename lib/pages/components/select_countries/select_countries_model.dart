import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'select_countries_widget.dart' show SelectCountriesWidget;
import 'package:flutter/material.dart';

class SelectCountriesModel extends FlutterFlowModel<SelectCountriesWidget> {
  ///  Local state fields for this component.

  CountrySelectedStruct? selectedCountry;
  void updateSelectedCountryStruct(Function(CountrySelectedStruct) updateFn) {
    updateFn(selectedCountry ??= CountrySelectedStruct());
  }

  bool isSelected = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'code_verification_widget.dart' show CodeVerificationWidget;
import 'package:flutter/material.dart';

class CodeVerificationModel extends FlutterFlowModel<CodeVerificationWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}

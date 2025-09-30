import '/flutter_flow/flutter_flow_util.dart';
import '/pages/components/appbar/appbar_widget.dart';
import '/pages/components/navbar/navbar_widget.dart';
import '/index.dart';
import 'saved_widget.dart' show SavedWidget;
import 'package:flutter/material.dart';

class SavedModel extends FlutterFlowModel<SavedWidget> {
  ///  Local state fields for this page.

  bool? heart = false;

  ///  State fields for stateful widgets in this page.

  // Model for appbar component.
  late AppbarModel appbarModel;
  // Model for navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
    navbarModel.dispose();
  }
}

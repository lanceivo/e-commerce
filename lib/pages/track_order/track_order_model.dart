import '/flutter_flow/flutter_flow_util.dart';
import '/pages/components/appbar/appbar_widget.dart';
import '/index.dart';
import 'track_order_widget.dart' show TrackOrderWidget;
import 'package:flutter/material.dart';

class TrackOrderModel extends FlutterFlowModel<TrackOrderWidget> {
  ///  Local state fields for this page.

  bool? defaultt;

  ///  State fields for stateful widgets in this page.

  // Model for appbar component.
  late AppbarModel appbarModel;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
  }
}

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'add_key_widget.dart' show AddKeyWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddKeyModel extends FlutterFlowModel<AddKeyWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - takeScanner] action in Button widget.
  FFUploadedFile? scanRes;
  // Stores action output result for [Backend Call - API (Upload Kunci Jawaban)] action in Button widget.
  ApiCallResponse? apiResult5fy;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

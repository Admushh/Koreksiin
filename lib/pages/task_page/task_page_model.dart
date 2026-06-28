import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/add_key_widget.dart';
import '/components/add_koreksi_widget.dart';
import '/components/kosong_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'task_page_widget.dart' show TaskPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TaskPageModel extends FlutterFlowModel<TaskPageWidget> {
  ///  Local state fields for this page.

  String? prevRes = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Alert Dialog - Custom Dialog] action in IconButton widget.
  String? resulz;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

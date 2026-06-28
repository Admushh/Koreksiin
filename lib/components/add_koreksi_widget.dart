import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'add_koreksi_model.dart';
export 'add_koreksi_model.dart';

class AddKoreksiWidget extends StatefulWidget {
  const AddKoreksiWidget({
    super.key,
    required this.examRefParam,
  });

  final DocumentReference? examRefParam;

  @override
  State<AddKoreksiWidget> createState() => _AddKoreksiWidgetState();
}

class _AddKoreksiWidgetState extends State<AddKoreksiWidget> {
  late AddKoreksiModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddKoreksiModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
      child: Container(
        width: 320.0,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 12.0,
              color: Color(0x33000000),
              offset: Offset(
                0.0,
                4.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Masukkan ID Siswa',
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF051091),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                      ),
                      Text(
                        'Nama Murid',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      TextFormField(
                        controller: _model.textController1,
                        focusNode: _model.textFieldFocusNode1,
                        autofocus: false,
                        textInputAction: TextInputAction.next,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintStyle:
                              FlutterFlowTheme.of(context).bodyLarge.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).alternate,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          filled: true,
                          fillColor: Color(0xFFD5E9FF),
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        minLines: 1,
                        validator: _model.textController1Validator
                            .asValidator(context),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nomor Absen',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      TextFormField(
                        controller: _model.textController2,
                        focusNode: _model.textFieldFocusNode2,
                        autofocus: false,
                        textInputAction: TextInputAction.done,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintStyle:
                              FlutterFlowTheme.of(context).bodyLarge.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).alternate,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          filled: true,
                          fillColor: Color(0xFFD5E9FF),
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        minLines: 1,
                        validator: _model.textController2Validator
                            .asValidator(context),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            FFButtonWidget(
                              onPressed: () async {
                                Navigator.pop(context, false);
                              },
                              text: 'Batal',
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFF5F5F5),
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      font: GoogleFonts.poppins(
                                        color: Color(0xFF666666),
                                      ),
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E0E0),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                if (_model.textController1.text.isEmpty || _model.textController2.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Harap isi Nama dan Nomor Absen terlebih dahulu!'),
                                      backgroundColor: FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                  return;
                                }
                                final file = await actions.takeGallery();
                                if (file == null) return;
                                _model.scanJWB = file;
                                _model.resultJWB = await ScanJawabanCall.call(
                                  myJawaban: _model.scanJWB,
                                );

                                if (!(_model.resultJWB?.succeeded ?? true)) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        getJsonField(
                                          (_model.resultJWB?.jsonBody ?? ''),
                                          r'''$.error''',
                                        )?.toString() ?? 'Gagal memindai gambar. Pastikan gambar adalah LJK yang valid.',
                                      ),
                                      backgroundColor: FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                  return;
                                }

                                var examResultRecordReference =
                                    ExamResultRecord.collection.doc();
                                await examResultRecordReference
                                    .set(createExamResultRecordData(
                                  examRef: widget.examRefParam,
                                  date: getCurrentTimestamp,
                                  namaSiswa: _model.textController1.text,
                                  absen:
                                      int.tryParse(_model.textController2.text),
                                  score: '0',
                                  summary: updateSummaryStruct(
                                    SummaryStruct(),
                                    clearUnsetFields: false,
                                    create: true,
                                  ),
                                ));
                                _model.newResDoc =
                                    ExamResultRecord.getDocumentFromData(
                                        createExamResultRecordData(
                                          examRef: widget.examRefParam,
                                          date: getCurrentTimestamp,
                                          namaSiswa:
                                              _model.textController1.text,
                                          absen: int.tryParse(
                                              _model.textController2.text),
                                          score: '0',
                                          summary: updateSummaryStruct(
                                            SummaryStruct(),
                                            clearUnsetFields: false,
                                            create: true,
                                          ),
                                        ),
                                        examResultRecordReference);

                                context.pushReplacementNamed(
                                  ReviewPageWidget.routeName,
                                  queryParameters: {
                                    'resultRef': serializeParam(
                                      _model.newResDoc?.reference,
                                      ParamType.DocumentReference,
                                    ),
                                    'previewScore': serializeParam(
                                      getJsonField(
                                        (_model.resultJWB?.jsonBody ?? ''),
                                        r'''$.score''',
                                      ).toString(),
                                      ParamType.String,
                                    ),
                                    'previewAnswer': serializeParam(
                                      (getJsonField(
                                        (_model.resultJWB?.jsonBody ?? ''),
                                        r'''$.details''',
                                        true,
                                      )
                                                  ?.toList()
                                                  .map<AnswerDetailStruct?>(
                                                      AnswerDetailStruct
                                                          .maybeFromMap)
                                                  .toList()
                                              as Iterable<AnswerDetailStruct?>)
                                          .withoutNulls,
                                      ParamType.DataStruct,
                                      isList: true,
                                    ),
                                    'summary': serializeParam(
                                      SummaryStruct.maybeFromMap(getJsonField(
                                        (_model.resultJWB?.jsonBody ?? ''),
                                        r'''$.summary''',
                                      )),
                                      ParamType.DataStruct,
                                    ),
                                  }.withoutNulls,
                                );

                                safeSetState(() {});
                              },
                              text: 'Galeri',
                              icon: Icon(
                                Icons.image,
                                color: Colors.white,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF009688),
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      font: GoogleFonts.poppins(
                                        color: Colors.white,
                                      ),
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                if (_model.textController1.text.isEmpty || _model.textController2.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Harap isi Nama dan Nomor Absen terlebih dahulu!'),
                                      backgroundColor: FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                  return;
                                }
                                final file = await actions.takeScanner();
                                if (file == null) return;
                                _model.scanJWB = file;
                                _model.resultJWB = await ScanJawabanCall.call(
                                  myJawaban: _model.scanJWB,
                                );

                                if (!(_model.resultJWB?.succeeded ?? true)) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        getJsonField(
                                          (_model.resultJWB?.jsonBody ?? ''),
                                          r'''$.error''',
                                        )?.toString() ?? 'Gagal memindai gambar. Pastikan gambar adalah LJK yang valid.',
                                      ),
                                      backgroundColor: FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                  return;
                                }

                                var examResultRecordReference =
                                    ExamResultRecord.collection.doc();
                                await examResultRecordReference
                                    .set(createExamResultRecordData(
                                  examRef: widget.examRefParam,
                                  date: getCurrentTimestamp,
                                  namaSiswa: _model.textController1.text,
                                  absen:
                                      int.tryParse(_model.textController2.text),
                                  score: '0',
                                  summary: updateSummaryStruct(
                                    SummaryStruct(),
                                    clearUnsetFields: false,
                                    create: true,
                                  ),
                                ));
                                _model.newResDoc =
                                    ExamResultRecord.getDocumentFromData(
                                        createExamResultRecordData(
                                          examRef: widget.examRefParam,
                                          date: getCurrentTimestamp,
                                          namaSiswa:
                                              _model.textController1.text,
                                          absen: int.tryParse(
                                              _model.textController2.text),
                                          score: '0',
                                          summary: updateSummaryStruct(
                                            SummaryStruct(),
                                            clearUnsetFields: false,
                                            create: true,
                                          ),
                                        ),
                                        examResultRecordReference);

                                context.pushReplacementNamed(
                                  ReviewPageWidget.routeName,
                                  queryParameters: {
                                    'resultRef': serializeParam(
                                      _model.newResDoc?.reference,
                                      ParamType.DocumentReference,
                                    ),
                                    'previewScore': serializeParam(
                                      getJsonField(
                                        (_model.resultJWB?.jsonBody ?? ''),
                                        r'''$.score''',
                                      ).toString(),
                                      ParamType.String,
                                    ),
                                    'previewAnswer': serializeParam(
                                      (getJsonField(
                                        (_model.resultJWB?.jsonBody ?? ''),
                                        r'''$.details''',
                                        true,
                                      )
                                                  ?.toList()
                                                  .map<AnswerDetailStruct?>(
                                                      AnswerDetailStruct
                                                          .maybeFromMap)
                                                  .toList()
                                              as Iterable<AnswerDetailStruct?>)
                                          .withoutNulls,
                                      ParamType.DataStruct,
                                      isList: true,
                                    ),
                                    'summary': serializeParam(
                                      SummaryStruct.maybeFromMap(getJsonField(
                                        (_model.resultJWB?.jsonBody ?? ''),
                                        r'''$.summary''',
                                      )),
                                      ParamType.DataStruct,
                                    ),
                                  }.withoutNulls,
                                );

                                safeSetState(() {});
                              },
                              text: 'Kamera',
                              icon: Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 15.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF051091),
                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                      font: GoogleFonts.poppins(
                                        color: Colors.white,
                                      ),
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                ].divide(SizedBox(height: 12.0)),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}

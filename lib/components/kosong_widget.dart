import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'kosong_model.dart';
export 'kosong_model.dart';

/// Create a simple empty state component centered in a Column.
///
/// Start with a large grey icon like 'folder_open' or 'assignment_late' at
/// the top with a size of 60px. Below the icon, add a headline text widget
/// displaying 'Daftar Masih Kosong' with a bold font weight and 18px size.
/// Center align all items horizontally and add a 16px gap between the icon
/// and the text to make it look clean.
class KosongWidget extends StatefulWidget {
  const KosongWidget({super.key});

  @override
  State<KosongWidget> createState() => _KosongWidgetState();
}

class _KosongWidgetState extends State<KosongWidget> {
  late KosongModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => KosongModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFA8A1A1),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.folder_open,
              color: Color(0xFFDCCCCC),
              size: 60.0,
            ),
            Text(
              'Daftar Masih Kosong',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: GoogleFonts.interTight(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
                    color: Color(0xFFDFD8D8),
                    fontSize: 18.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
            ),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}

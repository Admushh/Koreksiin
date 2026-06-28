// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'dart:async';
import 'package:cunning_document_scanner/cunning_document_scanner.dart';

/// UBAH DISINI: Hapus "List<...>" jadi cuma "FFUploadedFile?"
Future<FFUploadedFile?> takeScanner() async {
  try {
    // Panggil scanner (Limit 1 halaman biar gak bingung)
    List<String>? pictures =
        await CunningDocumentScanner.getPictures(isGalleryImportAllowed: true);

    // Jika user batal scan
    if (pictures == null || pictures.isEmpty) {
      return null;
    }

    // AMBIL YANG PERTAMA AJA (Index 0)
    String path = pictures.first;
    File file = File(path);

    // Return sebagai SATU file saja
    return FFUploadedFile(
      name: path.split('/').last,
      bytes: file.readAsBytesSync(),
    );
  } catch (e) {
    print('Error scanning document: $e');
    return null;
  }
}

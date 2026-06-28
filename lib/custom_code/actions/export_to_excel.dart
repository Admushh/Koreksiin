// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

// Tambahan import untuk bikin dan share file
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future exportToExcel(List<ExamResultRecord>? dataKoreksi) async {
  // 1. Cek kalau datanya kosong
  if (dataKoreksi == null || dataKoreksi.isEmpty) {
    return;
  }

  // 2. Bikin Header Kolom untuk Excel (CSV)
  String csvData = "No. Absen,Nama Siswa,Nilai,Benar,Salah\n";

  // 3. Looping data siswa dari Firestore
  for (var record in dataKoreksi) {
    // Tarik identifier siswa (misal absen atau nama)
    // Ingat: sesuaikan "record.absen" dengan nama field di FlutterFlow lu
    String identifier = record.absen?.toString() ?? "Tanpa Absen";
    String namaSiswa = record.namaSiswa ?? "Tanpa Nama";

    int hitungBenar = 0;
    int hitungSalah = 0;
    int totalSoal = 0;

    // Tarik Array/List detail_jawaban
    // Cek Autocomplete: ketik "record." lalu pilih nama field detail jawaban lu
    var listJawaban = record.detailJawaban;

    // 4. Looping untuk ngitung jumlah CORRECT dan WRONG
    if (listJawaban != null) {
      totalSoal = listJawaban.length;

      for (var item in listJawaban) {
        // Cek Autocomplete: pastikan nama field statusnya bener
        if (item.status == "CORRECT") {
          hitungBenar++;
        } else {
          hitungSalah++;
        }
      }
    }

    // 5. Kalkulasi Nilai Akhir Skala 100
    double nilaiAkhir = totalSoal > 0 ? (hitungBenar / totalSoal) * 100 : 0;
    String nilaiBulat =
        nilaiAkhir.toStringAsFixed(0); // Dibulatkan biar gak ada koma

    // Masukin ke baris baru Excel
    csvData += "$identifier,$namaSiswa,$nilaiBulat,$hitungBenar,$hitungSalah\n";
  }

  // 6. Proses pembuatan file fisik & Share
  try {
    final directory = await getTemporaryDirectory();
    final path = "${directory.path}/Rekap_Nilai_Koreksiin.csv";
    final file = File(path);

    await file.writeAsString(csvData);
    await Share.shareXFiles([XFile(path)],
        text: 'Berikut rekap nilai ujian siswa.');
  } catch (e) {
    print("Error saat export: $e");
  }
}

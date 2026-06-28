import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ExamAnswerRecord extends FirestoreRecord {
  ExamAnswerRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Kunci_Jawaban" field.
  String? _kunciJawaban;
  String get kunciJawaban => _kunciJawaban ?? '';
  bool hasKunciJawaban() => _kunciJawaban != null;

  // "Date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "Ujian" field.
  String? _ujian;
  String get ujian => _ujian ?? '';
  bool hasUjian() => _ujian != null;

  // "total_scan" field.
  int? _totalScan;
  int get totalScan => _totalScan ?? 0;
  bool hasTotalScan() => _totalScan != null;

  // "Kelas" field.
  String? _kelas;
  String get kelas => _kelas ?? '';
  bool hasKelas() => _kelas != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  void _initializeFields() {
    _kunciJawaban = snapshotData['Kunci_Jawaban'] as String?;
    _date = snapshotData['Date'] as DateTime?;
    _ujian = snapshotData['Ujian'] as String?;
    _totalScan = castToType<int>(snapshotData['total_scan']);
    _kelas = snapshotData['Kelas'] as String?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('exam_answer');

  static Stream<ExamAnswerRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ExamAnswerRecord.fromSnapshot(s));

  static Future<ExamAnswerRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ExamAnswerRecord.fromSnapshot(s));

  static ExamAnswerRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ExamAnswerRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ExamAnswerRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ExamAnswerRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ExamAnswerRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ExamAnswerRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createExamAnswerRecordData({
  String? kunciJawaban,
  DateTime? date,
  String? ujian,
  int? totalScan,
  String? kelas,
  DocumentReference? userRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Kunci_Jawaban': kunciJawaban,
      'Date': date,
      'Ujian': ujian,
      'total_scan': totalScan,
      'Kelas': kelas,
      'user_ref': userRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ExamAnswerRecordDocumentEquality implements Equality<ExamAnswerRecord> {
  const ExamAnswerRecordDocumentEquality();

  @override
  bool equals(ExamAnswerRecord? e1, ExamAnswerRecord? e2) {
    return e1?.kunciJawaban == e2?.kunciJawaban &&
        e1?.date == e2?.date &&
        e1?.ujian == e2?.ujian &&
        e1?.totalScan == e2?.totalScan &&
        e1?.kelas == e2?.kelas &&
        e1?.userRef == e2?.userRef;
  }

  @override
  int hash(ExamAnswerRecord? e) => const ListEquality().hash(
      [e?.kunciJawaban, e?.date, e?.ujian, e?.totalScan, e?.kelas, e?.userRef]);

  @override
  bool isValidKey(Object? o) => o is ExamAnswerRecord;
}

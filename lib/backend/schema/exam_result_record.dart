import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ExamResultRecord extends FirestoreRecord {
  ExamResultRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "exam_ref" field.
  DocumentReference? _examRef;
  DocumentReference? get examRef => _examRef;
  bool hasExamRef() => _examRef != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "nama_siswa" field.
  String? _namaSiswa;
  String get namaSiswa => _namaSiswa ?? '';
  bool hasNamaSiswa() => _namaSiswa != null;

  // "absen" field.
  int? _absen;
  int get absen => _absen ?? 0;
  bool hasAbsen() => _absen != null;

  // "detail_jawaban" field.
  List<AnswerDetailStruct>? _detailJawaban;
  List<AnswerDetailStruct> get detailJawaban => _detailJawaban ?? const [];
  bool hasDetailJawaban() => _detailJawaban != null;

  // "summary" field.
  SummaryStruct? _summary;
  SummaryStruct get summary => _summary ?? SummaryStruct();
  bool hasSummary() => _summary != null;

  // "score" field.
  String? _score;
  String get score => _score ?? '';
  bool hasScore() => _score != null;

  void _initializeFields() {
    _examRef = snapshotData['exam_ref'] as DocumentReference?;
    _date = snapshotData['date'] as DateTime?;
    _namaSiswa = snapshotData['nama_siswa'] as String?;
    _absen = castToType<int>(snapshotData['absen']);
    _detailJawaban = getStructList(
      snapshotData['detail_jawaban'],
      AnswerDetailStruct.fromMap,
    );
    _summary = snapshotData['summary'] is SummaryStruct
        ? snapshotData['summary']
        : SummaryStruct.maybeFromMap(snapshotData['summary']);
    _score = snapshotData['score'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('exam_result');

  static Stream<ExamResultRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ExamResultRecord.fromSnapshot(s));

  static Future<ExamResultRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ExamResultRecord.fromSnapshot(s));

  static ExamResultRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ExamResultRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ExamResultRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ExamResultRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ExamResultRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ExamResultRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createExamResultRecordData({
  DocumentReference? examRef,
  DateTime? date,
  String? namaSiswa,
  int? absen,
  SummaryStruct? summary,
  String? score,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'exam_ref': examRef,
      'date': date,
      'nama_siswa': namaSiswa,
      'absen': absen,
      'summary': SummaryStruct().toMap(),
      'score': score,
    }.withoutNulls,
  );

  // Handle nested data for "summary" field.
  addSummaryStructData(firestoreData, summary, 'summary');

  return firestoreData;
}

class ExamResultRecordDocumentEquality implements Equality<ExamResultRecord> {
  const ExamResultRecordDocumentEquality();

  @override
  bool equals(ExamResultRecord? e1, ExamResultRecord? e2) {
    const listEquality = ListEquality();
    return e1?.examRef == e2?.examRef &&
        e1?.date == e2?.date &&
        e1?.namaSiswa == e2?.namaSiswa &&
        e1?.absen == e2?.absen &&
        listEquality.equals(e1?.detailJawaban, e2?.detailJawaban) &&
        e1?.summary == e2?.summary &&
        e1?.score == e2?.score;
  }

  @override
  int hash(ExamResultRecord? e) => const ListEquality().hash([
        e?.examRef,
        e?.date,
        e?.namaSiswa,
        e?.absen,
        e?.detailJawaban,
        e?.summary,
        e?.score
      ]);

  @override
  bool isValidKey(Object? o) => o is ExamResultRecord;
}

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SummaryStruct extends FFFirebaseStruct {
  SummaryStruct({
    int? correct,
    int? wrong,
    int? empty,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _correct = correct,
        _wrong = wrong,
        _empty = empty,
        super(firestoreUtilData);

  // "correct" field.
  int? _correct;
  int get correct => _correct ?? 0;
  set correct(int? val) => _correct = val;

  void incrementCorrect(int amount) => correct = correct + amount;

  bool hasCorrect() => _correct != null;

  // "wrong" field.
  int? _wrong;
  int get wrong => _wrong ?? 0;
  set wrong(int? val) => _wrong = val;

  void incrementWrong(int amount) => wrong = wrong + amount;

  bool hasWrong() => _wrong != null;

  // "empty" field.
  int? _empty;
  int get empty => _empty ?? 0;
  set empty(int? val) => _empty = val;

  void incrementEmpty(int amount) => empty = empty + amount;

  bool hasEmpty() => _empty != null;

  static SummaryStruct fromMap(Map<String, dynamic> data) => SummaryStruct(
        correct: castToType<int>(data['correct']),
        wrong: castToType<int>(data['wrong']),
        empty: castToType<int>(data['empty']),
      );

  static SummaryStruct? maybeFromMap(dynamic data) =>
      data is Map ? SummaryStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'correct': _correct,
        'wrong': _wrong,
        'empty': _empty,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'correct': serializeParam(
          _correct,
          ParamType.int,
        ),
        'wrong': serializeParam(
          _wrong,
          ParamType.int,
        ),
        'empty': serializeParam(
          _empty,
          ParamType.int,
        ),
      }.withoutNulls;

  static SummaryStruct fromSerializableMap(Map<String, dynamic> data) =>
      SummaryStruct(
        correct: deserializeParam(
          data['correct'],
          ParamType.int,
          false,
        ),
        wrong: deserializeParam(
          data['wrong'],
          ParamType.int,
          false,
        ),
        empty: deserializeParam(
          data['empty'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'SummaryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SummaryStruct &&
        correct == other.correct &&
        wrong == other.wrong &&
        empty == other.empty;
  }

  @override
  int get hashCode => const ListEquality().hash([correct, wrong, empty]);
}

SummaryStruct createSummaryStruct({
  int? correct,
  int? wrong,
  int? empty,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SummaryStruct(
      correct: correct,
      wrong: wrong,
      empty: empty,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SummaryStruct? updateSummaryStruct(
  SummaryStruct? summary, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    summary
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSummaryStructData(
  Map<String, dynamic> firestoreData,
  SummaryStruct? summary,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (summary == null) {
    return;
  }
  if (summary.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && summary.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final summaryData = getSummaryFirestoreData(summary, forFieldValue);
  final nestedData = summaryData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = summary.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSummaryFirestoreData(
  SummaryStruct? summary, [
  bool forFieldValue = false,
]) {
  if (summary == null) {
    return {};
  }
  final firestoreData = mapToFirestore(summary.toMap());

  // Add any Firestore field values
  mapToFirestore(summary.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSummaryListFirestoreData(
  List<SummaryStruct>? summarys,
) =>
    summarys?.map((e) => getSummaryFirestoreData(e, true)).toList() ?? [];

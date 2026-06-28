// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AnswerDetailStruct extends FFFirebaseStruct {
  AnswerDetailStruct({
    int? questionNo,
    String? studentAnswer,
    String? correctAnswer,
    String? status,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _questionNo = questionNo,
        _studentAnswer = studentAnswer,
        _correctAnswer = correctAnswer,
        _status = status,
        super(firestoreUtilData);

  // "question_no" field.
  int? _questionNo;
  int get questionNo => _questionNo ?? 0;
  set questionNo(int? val) => _questionNo = val;

  void incrementQuestionNo(int amount) => questionNo = questionNo + amount;

  bool hasQuestionNo() => _questionNo != null;

  // "student_answer" field.
  String? _studentAnswer;
  String get studentAnswer => _studentAnswer ?? '';
  set studentAnswer(String? val) => _studentAnswer = val;

  bool hasStudentAnswer() => _studentAnswer != null;

  // "correct_answer" field.
  String? _correctAnswer;
  String get correctAnswer => _correctAnswer ?? '';
  set correctAnswer(String? val) => _correctAnswer = val;

  bool hasCorrectAnswer() => _correctAnswer != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  static AnswerDetailStruct fromMap(Map<String, dynamic> data) =>
      AnswerDetailStruct(
        questionNo: castToType<int>(data['question_no']),
        studentAnswer: data['student_answer'] as String?,
        correctAnswer: data['correct_answer'] as String?,
        status: data['status'] as String?,
      );

  static AnswerDetailStruct? maybeFromMap(dynamic data) => data is Map
      ? AnswerDetailStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'question_no': _questionNo,
        'student_answer': _studentAnswer,
        'correct_answer': _correctAnswer,
        'status': _status,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'question_no': serializeParam(
          _questionNo,
          ParamType.int,
        ),
        'student_answer': serializeParam(
          _studentAnswer,
          ParamType.String,
        ),
        'correct_answer': serializeParam(
          _correctAnswer,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
      }.withoutNulls;

  static AnswerDetailStruct fromSerializableMap(Map<String, dynamic> data) =>
      AnswerDetailStruct(
        questionNo: deserializeParam(
          data['question_no'],
          ParamType.int,
          false,
        ),
        studentAnswer: deserializeParam(
          data['student_answer'],
          ParamType.String,
          false,
        ),
        correctAnswer: deserializeParam(
          data['correct_answer'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'AnswerDetailStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AnswerDetailStruct &&
        questionNo == other.questionNo &&
        studentAnswer == other.studentAnswer &&
        correctAnswer == other.correctAnswer &&
        status == other.status;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([questionNo, studentAnswer, correctAnswer, status]);
}

AnswerDetailStruct createAnswerDetailStruct({
  int? questionNo,
  String? studentAnswer,
  String? correctAnswer,
  String? status,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AnswerDetailStruct(
      questionNo: questionNo,
      studentAnswer: studentAnswer,
      correctAnswer: correctAnswer,
      status: status,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AnswerDetailStruct? updateAnswerDetailStruct(
  AnswerDetailStruct? answerDetail, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    answerDetail
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAnswerDetailStructData(
  Map<String, dynamic> firestoreData,
  AnswerDetailStruct? answerDetail,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (answerDetail == null) {
    return;
  }
  if (answerDetail.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && answerDetail.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final answerDetailData =
      getAnswerDetailFirestoreData(answerDetail, forFieldValue);
  final nestedData =
      answerDetailData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = answerDetail.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAnswerDetailFirestoreData(
  AnswerDetailStruct? answerDetail, [
  bool forFieldValue = false,
]) {
  if (answerDetail == null) {
    return {};
  }
  final firestoreData = mapToFirestore(answerDetail.toMap());

  // Add any Firestore field values
  mapToFirestore(answerDetail.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAnswerDetailListFirestoreData(
  List<AnswerDetailStruct>? answerDetails,
) =>
    answerDetails?.map((e) => getAnswerDetailFirestoreData(e, true)).toList() ??
    [];

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionData _$SessionDataFromJson(Map<String, dynamic> json) => SessionData(
  sessionId: json['sessionId'] as String,
  mobileAppId: json['mobileAppId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  status: $enumDecode(_$SessionStatusEnumMap, json['status']),
  steps: (json['steps'] as List<dynamic>)
      .map((e) => ProcessingStep.fromJson(e as Map<String, dynamic>))
      .toList(),
  results: json['results'] as Map<String, dynamic>?,
  error: json['error'] as String?,
);

Map<String, dynamic> _$SessionDataToJson(SessionData instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'mobileAppId': instance.mobileAppId,
      'createdAt': instance.createdAt.toIso8601String(),
      'status': _$SessionStatusEnumMap[instance.status]!,
      'steps': instance.steps,
      'results': instance.results,
      'error': instance.error,
    };

const _$SessionStatusEnumMap = {
  SessionStatus.connecting: 'connecting',
  SessionStatus.connected: 'connected',
  SessionStatus.processing: 'processing',
  SessionStatus.completed: 'completed',
  SessionStatus.error: 'error',
  SessionStatus.disconnected: 'disconnected',
};

ProcessingStep _$ProcessingStepFromJson(Map<String, dynamic> json) =>
    ProcessingStep(
      stepId: json['stepId'] as String,
      name: json['name'] as String,
      status: $enumDecode(_$ProcessingStatusEnumMap, json['status']),
      progress: (json['progress'] as num).toDouble(),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      error: json['error'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ProcessingStepToJson(ProcessingStep instance) =>
    <String, dynamic>{
      'stepId': instance.stepId,
      'name': instance.name,
      'status': _$ProcessingStatusEnumMap[instance.status]!,
      'progress': instance.progress,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'error': instance.error,
      'data': instance.data,
    };

const _$ProcessingStatusEnumMap = {
  ProcessingStatus.pending: 'pending',
  ProcessingStatus.inProgress: 'inProgress',
  ProcessingStatus.completed: 'completed',
  ProcessingStatus.failed: 'failed',
  ProcessingStatus.skipped: 'skipped',
};

DocumentAnalysisResult _$DocumentAnalysisResultFromJson(
  Map<String, dynamic> json,
) => DocumentAnalysisResult(
  documentId: json['documentId'] as String,
  sessionId: json['sessionId'] as String,
  answers: (json['answers'] as List<dynamic>)
      .map((e) => AnswerResult.fromJson(e as Map<String, dynamic>))
      .toList(),
  overallScore: (json['overallScore'] as num).toDouble(),
  confidence: (json['confidence'] as num).toDouble(),
  processedAt: DateTime.parse(json['processedAt'] as String),
  metadata: json['metadata'] as Map<String, dynamic>,
);

Map<String, dynamic> _$DocumentAnalysisResultToJson(
  DocumentAnalysisResult instance,
) => <String, dynamic>{
  'documentId': instance.documentId,
  'sessionId': instance.sessionId,
  'answers': instance.answers,
  'overallScore': instance.overallScore,
  'confidence': instance.confidence,
  'processedAt': instance.processedAt.toIso8601String(),
  'metadata': instance.metadata,
};

AnswerResult _$AnswerResultFromJson(Map<String, dynamic> json) => AnswerResult(
  questionId: json['questionId'] as String,
  questionText: json['questionText'] as String,
  studentAnswer: json['studentAnswer'] as String?,
  correctAnswer: json['correctAnswer'] as String?,
  score: (json['score'] as num).toDouble(),
  confidence: (json['confidence'] as num).toDouble(),
  status: $enumDecode(_$AnswerStatusEnumMap, json['status']),
  feedback: (json['feedback'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  metadata: json['metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$AnswerResultToJson(AnswerResult instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'questionText': instance.questionText,
      'studentAnswer': instance.studentAnswer,
      'correctAnswer': instance.correctAnswer,
      'score': instance.score,
      'confidence': instance.confidence,
      'status': _$AnswerStatusEnumMap[instance.status]!,
      'feedback': instance.feedback,
      'metadata': instance.metadata,
    };

const _$AnswerStatusEnumMap = {
  AnswerStatus.correct: 'correct',
  AnswerStatus.incorrect: 'incorrect',
  AnswerStatus.partiallyCorrect: 'partiallyCorrect',
  AnswerStatus.notAnswered: 'notAnswered',
  AnswerStatus.needsReview: 'needsReview',
};

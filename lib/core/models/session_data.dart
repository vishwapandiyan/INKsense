import 'package:json_annotation/json_annotation.dart';

part 'session_data.g.dart';

@JsonSerializable()
class SessionData {
  final String sessionId;
  final String mobileAppId;
  final DateTime createdAt;
  final SessionStatus status;
  final List<ProcessingStep> steps;
  final Map<String, dynamic>? results;
  final String? error;

  const SessionData({
    required this.sessionId,
    required this.mobileAppId,
    required this.createdAt,
    required this.status,
    required this.steps,
    this.results,
    this.error,
  });

  factory SessionData.fromJson(Map<String, dynamic> json) =>
      _$SessionDataFromJson(json);

  Map<String, dynamic> toJson() => _$SessionDataToJson(this);

  SessionData copyWith({
    String? sessionId,
    String? mobileAppId,
    DateTime? createdAt,
    SessionStatus? status,
    List<ProcessingStep>? steps,
    Map<String, dynamic>? results,
    String? error,
  }) {
    return SessionData(
      sessionId: sessionId ?? this.sessionId,
      mobileAppId: mobileAppId ?? this.mobileAppId,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      steps: steps ?? this.steps,
      results: results ?? this.results,
      error: error ?? this.error,
    );
  }
}

@JsonSerializable()
class ProcessingStep {
  final String stepId;
  final String name;
  final ProcessingStatus status;
  final double progress;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final String? error;
  final Map<String, dynamic>? data;

  const ProcessingStep({
    required this.stepId,
    required this.name,
    required this.status,
    required this.progress,
    this.startedAt,
    this.completedAt,
    this.error,
    this.data,
  });

  factory ProcessingStep.fromJson(Map<String, dynamic> json) =>
      _$ProcessingStepFromJson(json);

  Map<String, dynamic> toJson() => _$ProcessingStepToJson(this);

  ProcessingStep copyWith({
    String? stepId,
    String? name,
    ProcessingStatus? status,
    double? progress,
    DateTime? startedAt,
    DateTime? completedAt,
    String? error,
    Map<String, dynamic>? data,
  }) {
    return ProcessingStep(
      stepId: stepId ?? this.stepId,
      name: name ?? this.name,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      error: error ?? this.error,
      data: data ?? this.data,
    );
  }
}

enum SessionStatus {
  connecting,
  connected,
  processing,
  completed,
  error,
  disconnected,
}

enum ProcessingStatus {
  pending,
  inProgress,
  completed,
  failed,
  skipped,
}

@JsonSerializable()
class DocumentAnalysisResult {
  final String documentId;
  final String sessionId;
  final List<AnswerResult> answers;
  final double overallScore;
  final double confidence;
  final DateTime processedAt;
  final Map<String, dynamic> metadata;

  const DocumentAnalysisResult({
    required this.documentId,
    required this.sessionId,
    required this.answers,
    required this.overallScore,
    required this.confidence,
    required this.processedAt,
    required this.metadata,
  });

  factory DocumentAnalysisResult.fromJson(Map<String, dynamic> json) =>
      _$DocumentAnalysisResultFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentAnalysisResultToJson(this);
}

@JsonSerializable()
class AnswerResult {
  final String questionId;
  final String questionText;
  final String? studentAnswer;
  final String? correctAnswer;
  final double score;
  final double confidence;
  final AnswerStatus status;
  final List<String>? feedback;
  final Map<String, dynamic>? metadata;

  const AnswerResult({
    required this.questionId,
    required this.questionText,
    this.studentAnswer,
    this.correctAnswer,
    required this.score,
    required this.confidence,
    required this.status,
    this.feedback,
    this.metadata,
  });

  factory AnswerResult.fromJson(Map<String, dynamic> json) =>
      _$AnswerResultFromJson(json);

  Map<String, dynamic> toJson() => _$AnswerResultToJson(this);
}

enum AnswerStatus {
  correct,
  incorrect,
  partiallyCorrect,
  notAnswered,
  needsReview,
}

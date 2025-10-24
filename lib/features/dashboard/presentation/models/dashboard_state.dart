import '../../../../core/models/session_data.dart';

class DashboardState {
  final bool isConnected;
  final String? sessionId;
  final String? mobileAppId;
  final String status;
  final DateTime? createdAt;
  final DateTime? connectedAt;
  final List<ProcessingStep> processingSteps;
  final String currentStep;
  final double overallProgress;
  final DocumentAnalysisResult? results;
  final List<ProcessingLogEntry> processingLog;
  final String? error;

  const DashboardState({
    required this.isConnected,
    this.sessionId,
    this.mobileAppId,
    required this.status,
    this.createdAt,
    this.connectedAt,
    required this.processingSteps,
    required this.currentStep,
    required this.overallProgress,
    this.results,
    required this.processingLog,
    this.error,
  });

  const DashboardState.initial()
      : isConnected = false,
        sessionId = null,
        mobileAppId = null,
        status = 'disconnected',
        createdAt = null,
        connectedAt = null,
        processingSteps = const [],
        currentStep = 'idle',
        overallProgress = 0.0,
        results = null,
        processingLog = const [],
        error = null;

  DashboardState copyWith({
    bool? isConnected,
    String? sessionId,
    String? mobileAppId,
    String? status,
    DateTime? createdAt,
    DateTime? connectedAt,
    List<ProcessingStep>? processingSteps,
    String? currentStep,
    double? overallProgress,
    DocumentAnalysisResult? results,
    List<ProcessingLogEntry>? processingLog,
    String? error,
  }) {
    return DashboardState(
      isConnected: isConnected ?? this.isConnected,
      sessionId: sessionId ?? this.sessionId,
      mobileAppId: mobileAppId ?? this.mobileAppId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      connectedAt: connectedAt ?? this.connectedAt,
      processingSteps: processingSteps ?? this.processingSteps,
      currentStep: currentStep ?? this.currentStep,
      overallProgress: overallProgress ?? this.overallProgress,
      results: results ?? this.results,
      processingLog: processingLog ?? this.processingLog,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DashboardState &&
        other.isConnected == isConnected &&
        other.sessionId == sessionId &&
        other.mobileAppId == mobileAppId &&
        other.status == status &&
        other.createdAt == createdAt &&
        other.connectedAt == connectedAt &&
        other.processingSteps == processingSteps &&
        other.currentStep == currentStep &&
        other.overallProgress == overallProgress &&
        other.results == results &&
        other.processingLog == processingLog &&
        other.error == error;
  }

  @override
  int get hashCode {
    return Object.hash(
      isConnected,
      sessionId,
      mobileAppId,
      status,
      createdAt,
      connectedAt,
      processingSteps,
      currentStep,
      overallProgress,
      results,
      processingLog,
      error,
    );
  }

  @override
  String toString() {
    return 'DashboardState('
        'isConnected: $isConnected, '
        'sessionId: $sessionId, '
        'mobileAppId: $mobileAppId, '
        'status: $status, '
        'createdAt: $createdAt, '
        'connectedAt: $connectedAt, '
        'processingSteps: $processingSteps, '
        'currentStep: $currentStep, '
        'overallProgress: $overallProgress, '
        'results: $results, '
        'processingLog: $processingLog, '
        'error: $error'
        ')';
  }
}

class ProcessingLogEntry {
  final String message;
  final String level;
  final DateTime timestamp;

  const ProcessingLogEntry({
    required this.message,
    required this.level,
    required this.timestamp,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProcessingLogEntry &&
        other.message == message &&
        other.level == level &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode {
    return Object.hash(message, level, timestamp);
  }

  @override
  String toString() {
    return 'ProcessingLogEntry('
        'message: $message, '
        'level: $level, '
        'timestamp: $timestamp'
        ')';
  }
}

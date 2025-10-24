import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../../../../core/models/websocket_message.dart';
import '../../../../core/models/session_data.dart';
import '../../../../core/utils/logger_config.dart';
import '../models/dashboard_state.dart';

class DashboardNotifier extends StateNotifier<DashboardState> {
  final Logger _logger = LoggerConfig.logger;

  DashboardNotifier() : super(const DashboardState.initial());

  /// Handle incoming WebSocket messages
  void handleWebSocketMessage(WebSocketMessage message) {
    _logger.d('Handling WebSocket message: ${message.type}');
    
    switch (message.type) {
      case 'connection_response':
        _handleConnectionResponse(message);
        break;
      case 'processing_status':
        _handleProcessingStatus(message);
        break;
      case 'results':
        _handleResults(message);
        break;
      case 'error':
        _handleError(message);
        break;
      default:
        _logger.w('Unknown message type: ${message.type}');
    }
  }

  /// Update session data
  void updateSession(SessionData session) {
    _logger.d('Updating session: ${session.sessionId}');
    
    state = state.copyWith(
      sessionId: session.sessionId,
      mobileAppId: session.mobileAppId,
      status: session.status.name,
      createdAt: session.createdAt,
      processingSteps: session.steps,
      isConnected: session.status == SessionStatus.connected,
    );
  }

  /// Handle connection response
  void _handleConnectionResponse(WebSocketMessage message) {
    final success = message.data?['success'] ?? false;
    
    if (success) {
      _logger.i('Connection confirmed');
      state = state.copyWith(
        isConnected: true,
        error: null,
      );
    } else {
      _logger.e('Connection failed: ${message.error}');
      state = state.copyWith(
        isConnected: false,
        error: message.error ?? 'Connection failed',
      );
    }
  }

  /// Handle processing status updates
  void _handleProcessingStatus(WebSocketMessage message) {
    final status = message.data?['status'] ?? 'unknown';
    final progress = (message.data?['progress'] ?? 0.0).toDouble();
    
    _logger.d('Processing status: $status (${(progress * 100).toInt()}%)');
    
    // Add to processing log
    final logEntry = ProcessingLogEntry(
      message: 'Processing status: $status',
      level: 'info',
      timestamp: DateTime.now(),
    );
    
    state = state.copyWith(
      currentStep: status,
      overallProgress: progress,
      processingLog: [...state.processingLog, logEntry],
    );
  }

  /// Handle results
  void _handleResults(WebSocketMessage message) {
    _logger.i('Results received');
    
    try {
      final results = DocumentAnalysisResult.fromJson(message.data!);
      
      state = state.copyWith(
        results: results,
        status: 'completed',
      );
      
      // Add to processing log
      final logEntry = ProcessingLogEntry(
        message: 'Results received: ${results.answers.length} answers processed',
        level: 'info',
        timestamp: DateTime.now(),
      );
      
      state = state.copyWith(
        processingLog: [...state.processingLog, logEntry],
      );
    } catch (e) {
      _logger.e('Failed to parse results: $e');
      
      final logEntry = ProcessingLogEntry(
        message: 'Failed to parse results: ${e.toString()}',
        level: 'error',
        timestamp: DateTime.now(),
      );
      
      state = state.copyWith(
        processingLog: [...state.processingLog, logEntry],
      );
    }
  }

  /// Handle error messages
  void _handleError(WebSocketMessage message) {
    _logger.e('Error from server: ${message.error}');
    
    final logEntry = ProcessingLogEntry(
      message: 'Error: ${message.error}',
      level: 'error',
      timestamp: DateTime.now(),
    );
    
    state = state.copyWith(
      error: message.error,
      processingLog: [...state.processingLog, logEntry],
    );
  }

  /// Refresh data
  void refreshData() {
    _logger.i('Refreshing dashboard data');
    
    // This would typically trigger a data refresh
    // For now, we'll just add a log entry
    final logEntry = ProcessingLogEntry(
      message: 'Data refresh requested',
      level: 'info',
      timestamp: DateTime.now(),
    );
    
    state = state.copyWith(
      processingLog: [...state.processingLog, logEntry],
    );
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Reset dashboard
  void reset() {
    state = const DashboardState.initial();
  }
}

final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>(
  (ref) => DashboardNotifier(),
);

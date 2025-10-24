import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../../../../core/services/websocket_service.dart';
import '../../../../core/utils/logger_config.dart';
import '../models/qr_scanner_state.dart';

class QRScannerNotifier extends StateNotifier<QRScannerState> {
  final WebSocketService _webSocketService = WebSocketService();
  final Logger _logger = LoggerConfig.logger;

  QRScannerNotifier() : super(const QRScannerState.initial());

  /// Connect to a session using the provided session ID
  Future<void> connectToSession(String sessionId) async {
    try {
      _logger.i('Connecting to session: $sessionId');
      
      state = state.copyWith(
        isConnecting: true,
        error: null,
      );

      final success = await _webSocketService.connectToSession(sessionId);
      
      if (success) {
        _logger.i('Successfully connected to session: $sessionId');
        state = state.copyWith(
          isConnecting: false,
          isConnected: true,
          sessionId: sessionId,
          error: null,
        );
        
        // Listen to WebSocket messages
        _listenToWebSocketMessages();
      } else {
        _logger.e('Failed to connect to session: $sessionId');
        state = state.copyWith(
          isConnecting: false,
          isConnected: false,
          error: 'Failed to connect to mobile app',
        );
      }
    } catch (e) {
      _logger.e('Error connecting to session: $e');
      state = state.copyWith(
        isConnecting: false,
        isConnected: false,
        error: 'Connection error: ${e.toString()}',
      );
    }
  }

  /// Listen to WebSocket messages
  void _listenToWebSocketMessages() {
    _webSocketService.messageStream?.listen(
      (message) {
        _logger.d('Received message: ${message.type}');
        _handleWebSocketMessage(message);
      },
      onError: (error) {
        _logger.e('WebSocket message error: $error');
        state = state.copyWith(
          error: 'Connection lost: ${error.toString()}',
          isConnected: false,
        );
      },
    );
  }

  /// Handle incoming WebSocket messages
  void _handleWebSocketMessage(dynamic message) {
    // This would handle different message types
    // For now, we'll just log them
    _logger.d('Handling message: ${message.runtimeType}');
  }

  /// Disconnect from current session
  Future<void> disconnect() async {
    try {
      _logger.i('Disconnecting from session');
      
      await _webSocketService.disconnect();
      
      state = const QRScannerState.initial();
    } catch (e) {
      _logger.e('Error disconnecting: $e');
    }
  }

  /// Clear any error state
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Reset to initial state
  void reset() {
    state = const QRScannerState.initial();
  }
}

final qrScannerProvider = StateNotifierProvider<QRScannerNotifier, QRScannerState>(
  (ref) => QRScannerNotifier(),
);

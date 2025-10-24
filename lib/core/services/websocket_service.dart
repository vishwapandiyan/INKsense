import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../models/websocket_message.dart';
import '../models/session_data.dart';
import '../utils/logger_config.dart';

class WebSocketService {
  static final WebSocketService _instance = WebSocketService._internal();
  factory WebSocketService() => _instance;
  WebSocketService._internal();

  WebSocketChannel? _channel;
  StreamController<WebSocketMessage>? _messageController;
  StreamController<SessionData>? _sessionController;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  String? _currentSessionId;
  bool _isConnected = false;

  final Logger _logger = LoggerConfig.logger;

  // Getters
  bool get isConnected => _isConnected;
  String? get currentSessionId => _currentSessionId;
  Stream<WebSocketMessage>? get messageStream => _messageController?.stream;
  Stream<SessionData>? get sessionStream => _sessionController?.stream;

  /// Initialize WebSocket connection
  Future<bool> connect({String? sessionId}) async {
    try {
      _logger.i('Attempting to connect to WebSocket...');
      
      _messageController = StreamController<WebSocketMessage>.broadcast();
      _sessionController = StreamController<SessionData>.broadcast();
      
      _channel = WebSocketChannel.connect(Uri.parse(AppConstants.wsBaseUrl));
      
      // Listen to incoming messages
      _channel!.stream.listen(
        _handleMessage,
        onError: _handleError,
        onDone: _handleDisconnection,
      );
      
      _isConnected = true;
      _currentSessionId = sessionId;
      _reconnectAttempts = 0;
      
      // Start heartbeat
      _startHeartbeat();
      
      // Send connection request if sessionId provided
      if (sessionId != null) {
        await sendMessage(WebSocketMessage.connectionRequest(sessionId));
      }
      
      _logger.i('WebSocket connected successfully');
      return true;
    } catch (e) {
      _logger.e('Failed to connect to WebSocket: $e');
      _handleError(e);
      return false;
    }
  }

  /// Send a message through WebSocket
  Future<void> sendMessage(WebSocketMessage message) async {
    if (_channel == null || !_isConnected) {
      _logger.w('Cannot send message: WebSocket not connected');
      return;
    }

    try {
      final jsonMessage = jsonEncode(message.toJson());
      _channel!.sink.add(jsonMessage);
      _logger.d('Message sent: ${message.type}');
    } catch (e) {
      _logger.e('Failed to send message: $e');
    }
  }

  /// Connect to a specific session
  Future<bool> connectToSession(String sessionId) async {
    _currentSessionId = sessionId;
    return await connect(sessionId: sessionId);
  }

  /// Disconnect from WebSocket
  Future<void> disconnect() async {
    _logger.i('Disconnecting from WebSocket...');
    
    _stopHeartbeat();
    _stopReconnectTimer();
    
    if (_channel != null) {
      await _channel!.sink.close(status.goingAway);
      _channel = null;
    }
    
    _isConnected = false;
    _currentSessionId = null;
    
    await _messageController?.close();
    await _sessionController?.close();
    
    _messageController = null;
    _sessionController = null;
    
    _logger.i('WebSocket disconnected');
  }

  /// Handle incoming messages
  void _handleMessage(dynamic data) {
    try {
      final Map<String, dynamic> jsonData = jsonDecode(data);
      final message = WebSocketMessage.fromJson(jsonData);
      
      _logger.d('Message received: ${message.type}');
      
      // Emit message to stream
      _messageController?.add(message);
      
      // Handle specific message types
      _handleSpecificMessage(message);
      
    } catch (e) {
      _logger.e('Failed to parse incoming message: $e');
    }
  }

  /// Handle specific message types
  void _handleSpecificMessage(WebSocketMessage message) {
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
        _handleErrorMessage(message);
        break;
      case 'heartbeat':
        _handleHeartbeat(message);
        break;
      default:
        _logger.w('Unknown message type: ${message.type}');
    }
  }

  /// Handle connection response
  void _handleConnectionResponse(WebSocketMessage message) {
    final success = message.data?['success'] ?? false;
    if (success) {
      _logger.i('Connection to session confirmed');
      _reconnectAttempts = 0;
    } else {
      _logger.e('Connection to session failed: ${message.error}');
    }
  }

  /// Handle processing status updates
  void _handleProcessingStatus(WebSocketMessage message) {
    if (message.sessionId != _currentSessionId) return;
    
    final status = message.data?['status'] ?? 'unknown';
    final progress = (message.data?['progress'] ?? 0.0).toDouble();
    
    _logger.d('Processing status: $status (${(progress * 100).toInt()}%)');
    
    // Update session data
    _updateSessionStatus(status, progress);
  }

  /// Handle results
  void _handleResults(WebSocketMessage message) {
    if (message.sessionId != _currentSessionId) return;
    
    _logger.i('Results received for session: ${message.sessionId}');
    
    // Parse results and update session
    if (message.data != null) {
      try {
        final results = DocumentAnalysisResult.fromJson(message.data!);
        _updateSessionResults(results);
      } catch (e) {
        _logger.e('Failed to parse results: $e');
      }
    }
  }

  /// Handle error messages
  void _handleErrorMessage(WebSocketMessage message) {
    _logger.e('Error from server: ${message.error}');
    
    // Update session with error
    _updateSessionError(message.error ?? 'Unknown error');
  }

  /// Handle heartbeat
  void _handleHeartbeat(WebSocketMessage message) {
    _logger.d('Heartbeat received');
  }

  /// Update session status
  void _updateSessionStatus(String status, double progress) {
    // This would typically update a session data model
    // For now, we'll just log the update
    _logger.d('Session status updated: $status, progress: $progress');
  }

  /// Update session results
  void _updateSessionResults(DocumentAnalysisResult results) {
    _logger.i('Session results updated: ${results.answers.length} answers processed');
  }

  /// Update session error
  void _updateSessionError(String error) {
    _logger.e('Session error: $error');
  }

  /// Handle WebSocket errors
  void _handleError(dynamic error) {
    _logger.e('WebSocket error: $error');
    _isConnected = false;
    _scheduleReconnect();
  }

  /// Handle WebSocket disconnection
  void _handleDisconnection() {
    _logger.w('WebSocket disconnected');
    _isConnected = false;
    _scheduleReconnect();
  }

  /// Start heartbeat timer
  void _startHeartbeat() {
    _heartbeatTimer = Timer.periodic(
      const Duration(seconds: 30),
      (timer) {
        if (_isConnected) {
          sendMessage(WebSocketMessage.heartbeat());
        }
      },
    );
  }

  /// Stop heartbeat timer
  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  /// Schedule reconnection
  void _scheduleReconnect() {
    if (_reconnectAttempts >= AppConstants.maxReconnectAttempts) {
      _logger.e('Max reconnection attempts reached');
      return;
    }

    _reconnectTimer = Timer(
      Duration(milliseconds: AppConstants.reconnectInterval * (_reconnectAttempts + 1)),
      () async {
        _reconnectAttempts++;
        _logger.i('Attempting to reconnect... (attempt $_reconnectAttempts)');
        await connect(sessionId: _currentSessionId);
      },
    );
  }

  /// Stop reconnect timer
  void _stopReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  /// Send image data for processing
  Future<void> sendImageData(String imageBase64) async {
    if (_currentSessionId == null) {
      _logger.w('Cannot send image: No active session');
      return;
    }

    final message = WebSocketMessage.imageData(_currentSessionId!, imageBase64);
    await sendMessage(message);
  }

  /// Request processing status
  Future<void> requestProcessingStatus() async {
    if (_currentSessionId == null) {
      _logger.w('Cannot request status: No active session');
      return;
    }

    final message = WebSocketMessage(
      type: 'status_request',
      sessionId: _currentSessionId,
      timestamp: DateTime.now().toIso8601String(),
    );
    await sendMessage(message);
  }
}

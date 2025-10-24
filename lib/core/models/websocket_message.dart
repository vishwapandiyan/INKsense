import 'package:json_annotation/json_annotation.dart';

part 'websocket_message.g.dart';

@JsonSerializable()
class WebSocketMessage {
  final String type;
  final String? sessionId;
  final Map<String, dynamic>? data;
  final String? timestamp;
  final String? error;

  const WebSocketMessage({
    required this.type,
    this.sessionId,
    this.data,
    this.timestamp,
    this.error,
  });

  factory WebSocketMessage.fromJson(Map<String, dynamic> json) =>
      _$WebSocketMessageFromJson(json);

  Map<String, dynamic> toJson() => _$WebSocketMessageToJson(this);

  factory WebSocketMessage.connectionRequest(String sessionId) {
    return WebSocketMessage(
      type: 'connection_request',
      sessionId: sessionId,
      timestamp: DateTime.now().toIso8601String(),
    );
  }

  factory WebSocketMessage.connectionResponse(bool success, {String? error}) {
    return WebSocketMessage(
      type: 'connection_response',
      data: {'success': success},
      timestamp: DateTime.now().toIso8601String(),
      error: error,
    );
  }

  factory WebSocketMessage.imageData(String sessionId, String imageBase64) {
    return WebSocketMessage(
      type: 'image_data',
      sessionId: sessionId,
      data: {'image': imageBase64},
      timestamp: DateTime.now().toIso8601String(),
    );
  }

  factory WebSocketMessage.processingStatus(String sessionId, String status, double progress) {
    return WebSocketMessage(
      type: 'processing_status',
      sessionId: sessionId,
      data: {
        'status': status,
        'progress': progress,
      },
      timestamp: DateTime.now().toIso8601String(),
    );
  }

  factory WebSocketMessage.results(String sessionId, Map<String, dynamic> results) {
    return WebSocketMessage(
      type: 'results',
      sessionId: sessionId,
      data: results,
      timestamp: DateTime.now().toIso8601String(),
    );
  }

  factory WebSocketMessage.error(String sessionId, String errorMessage) {
    return WebSocketMessage(
      type: 'error',
      sessionId: sessionId,
      error: errorMessage,
      timestamp: DateTime.now().toIso8601String(),
    );
  }

  factory WebSocketMessage.heartbeat() {
    return WebSocketMessage(
      type: 'heartbeat',
      timestamp: DateTime.now().toIso8601String(),
    );
  }
}

enum MessageType {
  connectionRequest,
  connectionResponse,
  imageData,
  processingStatus,
  results,
  error,
  heartbeat,
}

extension MessageTypeExtension on MessageType {
  String get value {
    switch (this) {
      case MessageType.connectionRequest:
        return 'connection_request';
      case MessageType.connectionResponse:
        return 'connection_response';
      case MessageType.imageData:
        return 'image_data';
      case MessageType.processingStatus:
        return 'processing_status';
      case MessageType.results:
        return 'results';
      case MessageType.error:
        return 'error';
      case MessageType.heartbeat:
        return 'heartbeat';
    }
  }
}

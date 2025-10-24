// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'websocket_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WebSocketMessage _$WebSocketMessageFromJson(Map<String, dynamic> json) =>
    WebSocketMessage(
      type: json['type'] as String,
      sessionId: json['sessionId'] as String?,
      data: json['data'] as Map<String, dynamic>?,
      timestamp: json['timestamp'] as String?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$WebSocketMessageToJson(WebSocketMessage instance) =>
    <String, dynamic>{
      'type': instance.type,
      'sessionId': instance.sessionId,
      'data': instance.data,
      'timestamp': instance.timestamp,
      'error': instance.error,
    };

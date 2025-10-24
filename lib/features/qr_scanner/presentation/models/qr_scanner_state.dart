class QRScannerState {
  final bool isConnecting;
  final bool isConnected;
  final String? sessionId;
  final String? error;
  final DateTime? connectedAt;

  const QRScannerState({
    required this.isConnecting,
    required this.isConnected,
    this.sessionId,
    this.error,
    this.connectedAt,
  });

  const QRScannerState.initial()
      : isConnecting = false,
        isConnected = false,
        sessionId = null,
        error = null,
        connectedAt = null;

  QRScannerState copyWith({
    bool? isConnecting,
    bool? isConnected,
    String? sessionId,
    String? error,
    DateTime? connectedAt,
  }) {
    return QRScannerState(
      isConnecting: isConnecting ?? this.isConnecting,
      isConnected: isConnected ?? this.isConnected,
      sessionId: sessionId ?? this.sessionId,
      error: error ?? this.error,
      connectedAt: connectedAt ?? this.connectedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is QRScannerState &&
        other.isConnecting == isConnecting &&
        other.isConnected == isConnected &&
        other.sessionId == sessionId &&
        other.error == error &&
        other.connectedAt == connectedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      isConnecting,
      isConnected,
      sessionId,
      error,
      connectedAt,
    );
  }

  @override
  String toString() {
    return 'QRScannerState('
        'isConnecting: $isConnecting, '
        'isConnected: $isConnected, '
        'sessionId: $sessionId, '
        'error: $error, '
        'connectedAt: $connectedAt'
        ')';
  }
}

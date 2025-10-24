class QRGeneratorState {
  final bool isGenerating;
  final String? sessionId;
  final String? qrData;
  final DateTime? generatedAt;
  final String? error;

  const QRGeneratorState({
    required this.isGenerating,
    this.sessionId,
    this.qrData,
    this.generatedAt,
    this.error,
  });

  const QRGeneratorState.initial()
      : isGenerating = false,
        sessionId = null,
        qrData = null,
        generatedAt = null,
        error = null;

  QRGeneratorState copyWith({
    bool? isGenerating,
    String? sessionId,
    String? qrData,
    DateTime? generatedAt,
    String? error,
  }) {
    return QRGeneratorState(
      isGenerating: isGenerating ?? this.isGenerating,
      sessionId: sessionId ?? this.sessionId,
      qrData: qrData ?? this.qrData,
      generatedAt: generatedAt ?? this.generatedAt,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is QRGeneratorState &&
        other.isGenerating == isGenerating &&
        other.sessionId == sessionId &&
        other.qrData == qrData &&
        other.generatedAt == generatedAt &&
        other.error == error;
  }

  @override
  int get hashCode {
    return Object.hash(
      isGenerating,
      sessionId,
      qrData,
      generatedAt,
      error,
    );
  }

  @override
  String toString() {
    return 'QRGeneratorState('
        'isGenerating: $isGenerating, '
        'sessionId: $sessionId, '
        'qrData: $qrData, '
        'generatedAt: $generatedAt, '
        'error: $error'
        ')';
  }
}

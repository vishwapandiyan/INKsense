class CameraState {
  final bool isCapturing;
  final bool isProcessing;
  final bool flashEnabled;
  final bool isFrontCamera;
  final List<CapturedPhoto> capturedPhotos;
  final String? error;

  const CameraState({
    required this.isCapturing,
    required this.isProcessing,
    required this.flashEnabled,
    required this.isFrontCamera,
    required this.capturedPhotos,
    this.error,
  });

  const CameraState.initial()
      : isCapturing = false,
        isProcessing = false,
        flashEnabled = false,
        isFrontCamera = false,
        capturedPhotos = const [],
        error = null;

  CameraState copyWith({
    bool? isCapturing,
    bool? isProcessing,
    bool? flashEnabled,
    bool? isFrontCamera,
    List<CapturedPhoto>? capturedPhotos,
    String? error,
  }) {
    return CameraState(
      isCapturing: isCapturing ?? this.isCapturing,
      isProcessing: isProcessing ?? this.isProcessing,
      flashEnabled: flashEnabled ?? this.flashEnabled,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      capturedPhotos: capturedPhotos ?? this.capturedPhotos,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CameraState &&
        other.isCapturing == isCapturing &&
        other.isProcessing == isProcessing &&
        other.flashEnabled == flashEnabled &&
        other.isFrontCamera == isFrontCamera &&
        other.capturedPhotos == capturedPhotos &&
        other.error == error;
  }

  @override
  int get hashCode {
    return Object.hash(
      isCapturing,
      isProcessing,
      flashEnabled,
      isFrontCamera,
      capturedPhotos,
      error,
    );
  }

  @override
  String toString() {
    return 'CameraState('
        'isCapturing: $isCapturing, '
        'isProcessing: $isProcessing, '
        'flashEnabled: $flashEnabled, '
        'isFrontCamera: $isFrontCamera, '
        'capturedPhotos: $capturedPhotos, '
        'error: $error'
        ')';
  }
}

class CapturedPhoto {
  final String id;
  final DateTime timestamp;
  final String filePath;
  final bool processed;

  const CapturedPhoto({
    required this.id,
    required this.timestamp,
    required this.filePath,
    required this.processed,
  });

  CapturedPhoto copyWith({
    String? id,
    DateTime? timestamp,
    String? filePath,
    bool? processed,
  }) {
    return CapturedPhoto(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      filePath: filePath ?? this.filePath,
      processed: processed ?? this.processed,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CapturedPhoto &&
        other.id == id &&
        other.timestamp == timestamp &&
        other.filePath == filePath &&
        other.processed == processed;
  }

  @override
  int get hashCode {
    return Object.hash(id, timestamp, filePath, processed);
  }

  @override
  String toString() {
    return 'CapturedPhoto('
        'id: $id, '
        'timestamp: $timestamp, '
        'filePath: $filePath, '
        'processed: $processed'
        ')';
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/logger_config.dart';
import '../models/camera_state.dart';

class CameraNotifier extends StateNotifier<CameraState> {
  final Logger _logger = LoggerConfig.logger;

  CameraNotifier() : super(const CameraState.initial());

  /// Capture a photo
  Future<void> capturePhoto() async {
    try {
      _logger.i('Capturing photo...');
      
      if (state.capturedPhotos.length >= AppConstants.maxPhotosPerSession) {
        _logger.w('Maximum photos per session reached');
        return;
      }

      // Simulate photo capture
      final photoId = DateTime.now().millisecondsSinceEpoch.toString();
      final photo = CapturedPhoto(
        id: photoId,
        timestamp: DateTime.now(),
        filePath: '/path/to/photo_$photoId.jpg',
        processed: false,
      );

      state = state.copyWith(
        capturedPhotos: [...state.capturedPhotos, photo],
        isCapturing: false,
      );

      _logger.i('Photo captured successfully: $photoId');
    } catch (e) {
      _logger.e('Failed to capture photo', e);
      state = state.copyWith(
        isCapturing: false,
        error: 'Failed to capture photo: ${e.toString()}',
      );
    }
  }

  /// Toggle flash
  void toggleFlash() {
    state = state.copyWith(
      flashEnabled: !state.flashEnabled,
    );
    _logger.d('Flash toggled: ${state.flashEnabled}');
  }

  /// Switch camera
  void switchCamera() {
    state = state.copyWith(
      isFrontCamera: !state.isFrontCamera,
    );
    _logger.d('Camera switched: ${state.isFrontCamera ? 'Front' : 'Back'}');
  }

  /// Process all captured photos
  Future<void> processPhotos() async {
    try {
      _logger.i('Processing ${state.capturedPhotos.length} photos...');
      
      state = state.copyWith(
        isProcessing: true,
        error: null,
      );

      // Simulate processing delay
      await Future.delayed(const Duration(seconds: 2));

      // Mark photos as processed
      final processedPhotos = state.capturedPhotos.map((photo) {
        return photo.copyWith(processed: true);
      }).toList();

      state = state.copyWith(
        capturedPhotos: processedPhotos,
        isProcessing: false,
      );

      _logger.i('Photos processed successfully');
    } catch (e) {
      _logger.e('Failed to process photos', e);
      state = state.copyWith(
        isProcessing: false,
        error: 'Failed to process photos: ${e.toString()}',
      );
    }
  }

  /// Clear all captured photos
  void clearPhotos() {
    state = state.copyWith(
      capturedPhotos: [],
      error: null,
    );
    _logger.i('All photos cleared');
  }

  /// Remove a specific photo
  void removePhoto(String photoId) {
    final updatedPhotos = state.capturedPhotos
        .where((photo) => photo.id != photoId)
        .toList();
    
    state = state.copyWith(
      capturedPhotos: updatedPhotos,
    );
    _logger.i('Photo removed: $photoId');
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }
}

final cameraProvider = StateNotifierProvider<CameraNotifier, CameraState>(
  (ref) => CameraNotifier(),
);

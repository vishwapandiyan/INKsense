import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/logger_config.dart';
import '../models/qr_generator_state.dart';

class QRGeneratorNotifier extends StateNotifier<QRGeneratorState> {
  final Logger _logger = LoggerConfig.logger;

  QRGeneratorNotifier() : super(const QRGeneratorState.initial());

  /// Generate QR code for a session
  Future<void> generateQRCode(String sessionId) async {
    try {
      _logger.i('Generating QR code for session: $sessionId');
      
      state = state.copyWith(
        isGenerating: true,
        error: null,
      );

      // Create QR code data
      final qrData = '${AppConstants.qrCodePrefix}$sessionId';
      
      // Simulate generation delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      _logger.i('QR code generated successfully');
      
      state = state.copyWith(
        isGenerating: false,
        sessionId: sessionId,
        qrData: qrData,
        generatedAt: DateTime.now(),
        error: null,
      );
    } catch (e) {
      _logger.e('Failed to generate QR code', e);
      state = state.copyWith(
        isGenerating: false,
        error: 'Failed to generate QR code: ${e.toString()}',
      );
    }
  }

  /// Clear current QR code
  void clearQRCode() {
    state = const QRGeneratorState.initial();
  }

  /// Regenerate QR code with new session ID
  Future<void> regenerateQRCode() async {
    if (state.sessionId != null) {
      await generateQRCode(state.sessionId!);
    }
  }
}

final qrGeneratorProvider = StateNotifierProvider<QRGeneratorNotifier, QRGeneratorState>(
  (ref) => QRGeneratorNotifier(),
);

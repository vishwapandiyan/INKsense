import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../../../../core/utils/logger_config.dart';
import '../models/qr_generator_state.dart';

class QRGeneratorNotifier extends StateNotifier<QRGeneratorState> {
  final Logger _logger = LoggerConfig.logger;

  QRGeneratorNotifier() : super(const QRGeneratorState.initial());

  Future<void> generateQRCode(String sessionId) async {
    try {
      _logger.i('Generating QR code for session: $sessionId');
      
      state = state.copyWith(
        isGenerating: true,
        sessionId: sessionId,
        error: null,
      );

      // Simulate QR code generation delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Create QR data with session information
      final qrData = 'inksense://session/$sessionId';
      
      state = state.copyWith(
        isGenerating: false,
        qrData: qrData,
        generatedAt: DateTime.now(),
      );

      _logger.i('QR code generated successfully: $qrData');
    } catch (e) {
      _logger.e('Error generating QR code: $e');
      state = state.copyWith(
        isGenerating: false,
        error: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void reset() {
    state = const QRGeneratorState.initial();
  }
}

final qrGeneratorProvider = StateNotifierProvider<QRGeneratorNotifier, QRGeneratorState>(
  (ref) => QRGeneratorNotifier(),
);
class AppConstants {
  // App Information
  static const String appName = 'InkSense';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Multi-agentic AI system for automated answer sheet evaluation';
  
  // WebSocket Configuration
  static const String wsBaseUrl = 'ws://localhost:8080/ws';
  static const String httpBaseUrl = 'http://localhost:8080/api';
  static const int connectionTimeout = 30000; // 30 seconds
  static const int reconnectInterval = 5000; // 5 seconds
  static const int maxReconnectAttempts = 5;
  
  // QR Code Configuration
  static const String qrCodePrefix = 'inksense://session/';
  static const int qrCodeSize = 200;
  static const int qrCodeErrorCorrectionLevel = 3;
  
  // Image Processing
  static const int maxImageSize = 10 * 1024 * 1024; // 10MB
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png', 'webp'];
  static const int imageQuality = 85;
  
  // UI Configuration
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Error Messages
  static const String connectionError = 'Failed to connect to mobile app';
  static const String qrScanError = 'Failed to scan QR code';
  static const String imageProcessingError = 'Failed to process image';
  static const String websocketError = 'WebSocket connection failed';
  
  // Success Messages
  static const String connectionSuccess = 'Successfully connected to mobile app';
  static const String qrScanSuccess = 'QR code scanned successfully';
  static const String imageProcessingSuccess = 'Image processed successfully';
}

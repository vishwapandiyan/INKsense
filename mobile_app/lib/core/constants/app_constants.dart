class AppConstants {
  // App Information
  static const String appName = 'InkSense Mobile';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Mobile app for document analysis and QR code generation';
  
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
  static const int maxImageWidth = 1920;
  static const int maxImageHeight = 1080;
  
  // Camera Configuration
  static const double cameraAspectRatio = 16 / 9;
  static const int maxPhotosPerSession = 50;
  static const Duration photoCaptureDelay = Duration(milliseconds: 500);
  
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
  static const String cameraPermissionError = 'Camera permission is required to capture photos';
  static const String storagePermissionError = 'Storage permission is required to save photos';
  static const String qrGenerationError = 'Failed to generate QR code';
  static const String imageProcessingError = 'Failed to process image';
  static const String websocketError = 'WebSocket connection failed';
  
  // Success Messages
  static const String photoCapturedSuccess = 'Photo captured successfully';
  static const String qrGeneratedSuccess = 'QR code generated successfully';
  static const String imageProcessedSuccess = 'Image processed successfully';
  static const String connectionSuccess = 'Successfully connected to web app';
}

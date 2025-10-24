# InkSense - Multi-Agentic AI System for Automated Answer Sheet Evaluation

A comprehensive Flutter-based system that integrates QR code scanning, real-time WebSocket communication, and multi-agentic AI processing for automated evaluation of handwritten answer sheets.

## 🚀 Features

### Web Application
- **QR Code Scanner**: Real-time QR code scanning to connect with mobile apps
- **Real-time Dashboard**: Live monitoring of document processing pipeline
- **Multi-Agent Visualization**: Visual representation of AI agent processing steps
- **Results Display**: Comprehensive analysis results with confidence scoring
- **WebSocket Communication**: Real-time data synchronization with mobile devices

### Mobile Application
- **QR Code Generation**: Generate unique session QR codes for web app connection
- **Document Scanner**: Camera integration for capturing answer sheets
- **Real-time Processing**: Live document analysis and processing
- **Session Management**: Manage multiple scanning sessions
- **Offline Capability**: Continue working without internet connection

## 🏗️ Architecture

### Multi-Agent System Components

1. **Router Agent**: Decides processing pipeline for detected regions
2. **Grader Agent**: Evaluates answers and generates semantic scores
3. **Supervisor Agent**: Validates and aggregates results from other agents
4. **Matafion**: Specialized mathematical expression processing

### Technology Stack

- **Frontend**: Flutter (Web + Mobile)
- **State Management**: Riverpod
- **Real-time Communication**: WebSockets
- **Image Processing**: Flutter Camera, Image Picker
- **QR Code**: QR Flutter, QR Code Scanner
- **UI Components**: Material Design 3, Custom Animations

## 📁 Project Structure

```
InkSense/
├── lib/                          # Web Application
│   ├── core/                     # Core utilities and services
│   │   ├── constants/            # App constants
│   │   ├── models/               # Data models
│   │   ├── services/             # WebSocket and API services
│   │   ├── theme/                # App theming
│   │   └── utils/                # Utility functions
│   ├── features/                 # Feature modules
│   │   ├── dashboard/            # Dashboard feature
│   │   ├── qr_scanner/           # QR scanner feature
│   │   └── splash/               # Splash screen
│   └── main.dart                 # App entry point
├── mobile_app/                   # Mobile Application
│   ├── lib/                      # Mobile app source code
│   │   ├── core/                 # Core utilities
│   │   ├── features/             # Feature modules
│   │   │   ├── camera/           # Camera functionality
│   │   │   ├── qr_generator/     # QR code generation
│   │   │   └── splash/           # Splash screen
│   │   └── main.dart             # Mobile app entry point
│   └── pubspec.yaml              # Mobile app dependencies
├── assets/                       # Static assets
└── pubspec.yaml                  # Web app dependencies
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)
- Web browser (Chrome, Firefox, Safari, Edge)
- Mobile device or emulator (for mobile app)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd InkSense
   ```

2. **Install dependencies**
   ```bash
   # Install web app dependencies
   flutter pub get
   
   # Install mobile app dependencies
   cd mobile_app
   flutter pub get
   cd ..
   ```

3. **Run code generation**
   ```bash
   flutter packages pub run build_runner build
   ```

### Running the Applications

#### Web Application
```bash
flutter run -d web-server --web-port 8080
```
The web app will be available at `http://localhost:8080`

#### Mobile Application
```bash
cd mobile_app
flutter run
```

## 🔧 Configuration

### WebSocket Configuration
Update the WebSocket URL in `lib/core/constants/app_constants.dart`:
```dart
static const String wsBaseUrl = 'ws://localhost:8080/ws';
static const String httpBaseUrl = 'http://localhost:8080/api';
```

### QR Code Configuration
Customize QR code settings in the constants file:
```dart
static const String qrCodePrefix = 'inksense://session/';
static const int qrCodeSize = 200;
static const int qrCodeErrorCorrectionLevel = 3;
```

## 📱 Usage

### Web Application Workflow

1. **Open the web app** in your browser
2. **Click "Scan QR Code"** to open the QR scanner
3. **Scan the QR code** displayed on the mobile app
4. **Monitor the dashboard** for real-time processing updates
5. **View results** when processing is complete

### Mobile Application Workflow

1. **Launch the mobile app**
2. **Generate a QR code** for your session
3. **Start the camera** to capture documents
4. **Capture answer sheets** by tapping the camera button
5. **Process photos** to send them for analysis

## 🔄 Real-time Communication

The system uses WebSocket communication for real-time data synchronization:

### Message Types
- `connection_request`: Initial connection request
- `connection_response`: Connection confirmation
- `image_data`: Image data transmission
- `processing_status`: Processing progress updates
- `results`: Final analysis results
- `error`: Error messages
- `heartbeat`: Connection keep-alive

### Data Flow
1. Mobile app generates QR code with session ID
2. Web app scans QR code and connects via WebSocket
3. Mobile app captures and sends images
4. Web app processes images through AI agents
5. Results are displayed in real-time on web dashboard

## 🎨 UI/UX Features

### Design System
- **Material Design 3** with custom color palette
- **Responsive design** for all screen sizes
- **Dark/Light theme** support
- **Smooth animations** and transitions
- **Accessibility** compliant

### Key Components
- **QR Scanner Overlay**: Custom scanning interface
- **Processing Pipeline**: Visual progress tracking
- **Results Visualization**: Comprehensive analysis display
- **Error Handling**: User-friendly error messages
- **Loading States**: Smooth loading animations

## 🧪 Testing

### Running Tests
```bash
# Run web app tests
flutter test

# Run mobile app tests
cd mobile_app
flutter test
```

### Test Coverage
- Unit tests for providers and services
- Widget tests for UI components
- Integration tests for end-to-end workflows

## 📚 API Documentation

### WebSocket API

#### Connection Request
```json
{
  "type": "connection_request",
  "sessionId": "uuid-string",
  "timestamp": "2024-01-01T00:00:00Z"
}
```

#### Image Data
```json
{
  "type": "image_data",
  "sessionId": "uuid-string",
  "data": {
    "image": "base64-encoded-image"
  },
  "timestamp": "2024-01-01T00:00:00Z"
}
```

#### Processing Status
```json
{
  "type": "processing_status",
  "sessionId": "uuid-string",
  "data": {
    "status": "processing",
    "progress": 0.75
  },
  "timestamp": "2024-01-01T00:00:00Z"
}
```

## 🚨 Error Handling

### Common Error Scenarios
- **Connection failures**: Automatic reconnection with exponential backoff
- **Image processing errors**: Graceful degradation with user feedback
- **QR code scanning failures**: Clear error messages and retry options
- **WebSocket disconnections**: Automatic reconnection and state recovery

### Error Recovery
- **Automatic retries** for transient failures
- **User-friendly error messages** with actionable suggestions
- **Fallback mechanisms** for critical functionality
- **State persistence** across reconnections

## 🔒 Security Considerations

### Data Protection
- **Secure WebSocket connections** (WSS in production)
- **Input validation** for all user inputs
- **Image data sanitization** before processing
- **Session management** with secure token generation

### Privacy
- **Local image processing** when possible
- **Minimal data retention** policies
- **User consent** for data processing
- **GDPR compliance** ready

## 🚀 Deployment

### Web Application
```bash
# Build for production
flutter build web --release

# Deploy to web server
# Copy build/web/* to your web server
```

### Mobile Application
```bash
# Build for Android
flutter build apk --release

# Build for iOS
flutter build ios --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Check the documentation
- Review the code examples

## 🔮 Future Enhancements

- **Advanced AI Models**: Integration with more sophisticated AI models
- **Batch Processing**: Support for multiple document processing
- **Cloud Integration**: Cloud-based processing and storage
- **Analytics Dashboard**: Advanced analytics and reporting
- **Multi-language Support**: Internationalization support
- **Offline Mode**: Enhanced offline functionality

---

**InkSense** - Revolutionizing educational assessment through intelligent automation.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/websocket_service.dart';
import '../../../../core/utils/logger_config.dart';
import '../../../../core/theme/app_theme.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/connection_status_widget.dart';
import '../widgets/processing_pipeline_widget.dart';
import '../widgets/results_widget.dart';
import '../widgets/session_info_widget.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final WebSocketService _webSocketService = WebSocketService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initializeDashboard();
  }

  void _initializeDashboard() {
    // Listen to WebSocket messages
    _webSocketService.messageStream?.listen((message) {
      ref.read(dashboardProvider.notifier).handleWebSocketMessage(message);
    });

    // Listen to session updates
    _webSocketService.sessionStream?.listen((session) {
      ref.read(dashboardProvider.notifier).updateSession(session);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('InkSense Dashboard'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(dashboardProvider.notifier).refreshData();
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              _showSettingsDialog();
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.info_outline), text: 'Session'),
            Tab(icon: Icon(Icons.settings), text: 'Processing'),
            Tab(icon: Icon(Icons.analytics), text: 'Results'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Session Tab
          _buildSessionTab(dashboardState),
          
          // Processing Tab
          _buildProcessingTab(dashboardState),
          
          // Results Tab
          _buildResultsTab(dashboardState),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showQRScannerDialog();
        },
        icon: const Icon(Icons.qr_code),
        label: const Text('Generate QR Code'),
      ),
    );
  }

  Widget _buildSessionTab(dynamic dashboardState) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Connection Status
          ConnectionStatusWidget(
            isConnected: dashboardState.isConnected,
            sessionId: dashboardState.sessionId,
            connectedAt: dashboardState.connectedAt,
          ),
          
          const SizedBox(height: AppConstants.defaultPadding),
          
          // Session Info
          SessionInfoWidget(
            sessionId: dashboardState.sessionId,
            mobileAppId: dashboardState.mobileAppId,
            status: dashboardState.status,
            createdAt: dashboardState.createdAt,
          ),
          
          const SizedBox(height: AppConstants.defaultPadding),
          
          // Quick Actions
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppConstants.smallPadding),
                  Wrap(
                    spacing: AppConstants.smallPadding,
                    runSpacing: AppConstants.smallPadding,
                    children: [
                      ElevatedButton.icon(
                        onPressed: dashboardState.isConnected
                            ? () {
                                _webSocketService.requestProcessingStatus();
                              }
                            : null,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Refresh Status'),
                      ),
                      ElevatedButton.icon(
                        onPressed: dashboardState.isConnected
                            ? () {
                                _showDisconnectDialog();
                              }
                            : null,
                        icon: const Icon(Icons.link_off),
                        label: const Text('Disconnect'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessingTab(dynamic dashboardState) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Processing Pipeline
          ProcessingPipelineWidget(
            steps: dashboardState.processingSteps,
            currentStep: dashboardState.currentStep,
            overallProgress: dashboardState.overallProgress,
          ),
          
          const SizedBox(height: AppConstants.defaultPadding),
          
          // Processing Log
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Processing Log',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppConstants.smallPadding),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                    child: ListView.builder(
                      itemCount: dashboardState.processingLog.length,
                      itemBuilder: (context, index) {
                        final logEntry = dashboardState.processingLog[index];
                        return ListTile(
                          dense: true,
                          leading: Icon(
                            _getLogIcon(logEntry.level),
                            size: 16,
                            color: _getLogColor(logEntry.level),
                          ),
                          title: Text(
                            logEntry.message,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          subtitle: Text(
                            logEntry.timestamp.toString(),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsTab(dynamic dashboardState) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Results Summary
          if (dashboardState.results != null)
            ResultsWidget(
              results: dashboardState.results!,
              onExport: () {
                _showExportDialog();
              },
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  children: [
                    Icon(
                      Icons.analytics_outlined,
                      size: 64,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No Results Yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Results will appear here once processing is complete.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  IconData _getLogIcon(String level) {
    switch (level.toLowerCase()) {
      case 'info':
        return Icons.info;
      case 'warning':
        return Icons.warning;
      case 'error':
        return Icons.error;
      default:
        return Icons.info;
    }
  }

  Color _getLogColor(String level) {
    switch (level.toLowerCase()) {
      case 'info':
        return Theme.of(context).colorScheme.primary;
      case 'warning':
        return AppTheme.warningColor;
      case 'error':
        return Theme.of(context).colorScheme.error;
      default:
        return Theme.of(context).colorScheme.outline;
    }
  }

  void _showQRScannerDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Generate QR Code'),
        content: const Text(
          'To connect to a mobile app, you need to generate a QR code. '
          'The mobile app will scan this QR code to establish connection.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/qr-generator');
            },
            child: const Text('Generate QR Code'),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settings'),
        content: const Text('Settings dialog will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showDisconnectDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Disconnect'),
        content: const Text(
          'Are you sure you want to disconnect from the mobile app?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _webSocketService.disconnect();
              Navigator.of(context).pushReplacementNamed('/qr-generator');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
  }

  void _showExportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Results'),
        content: const Text('Export functionality will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

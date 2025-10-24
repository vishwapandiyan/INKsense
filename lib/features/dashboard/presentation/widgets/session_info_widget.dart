import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';

class SessionInfoWidget extends StatelessWidget {
  final String? sessionId;
  final String? mobileAppId;
  final String status;
  final DateTime? createdAt;

  const SessionInfoWidget({
    super.key,
    this.sessionId,
    this.mobileAppId,
    required this.status,
    this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Session Information',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              context,
              'Session ID',
              sessionId ?? 'Not available',
              Icons.fingerprint,
            ),
            const SizedBox(height: 8),
            _buildInfoRow(
              context,
              'Mobile App ID',
              mobileAppId ?? 'Not available',
              Icons.phone_android,
            ),
            const SizedBox(height: 8),
            _buildInfoRow(
              context,
              'Status',
              _formatStatus(status),
              _getStatusIcon(status),
              statusColor: _getStatusColor(status),
            ),
            if (createdAt != null) ...[
              const SizedBox(height: 8),
              _buildInfoRow(
                context,
                'Created At',
                DateFormat('MMM dd, yyyy - HH:mm:ss').format(createdAt!),
                Icons.schedule,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    Color? statusColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: statusColor ?? Theme.of(context).colorScheme.outline,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: statusColor ?? Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatStatus(String status) {
    switch (status.toLowerCase()) {
      case 'connecting':
        return 'Connecting...';
      case 'connected':
        return 'Connected';
      case 'processing':
        return 'Processing';
      case 'completed':
        return 'Completed';
      case 'error':
        return 'Error';
      case 'disconnected':
        return 'Disconnected';
      default:
        return status;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'connecting':
        return Icons.sync;
      case 'connected':
        return Icons.check_circle;
      case 'processing':
        return Icons.sync;
      case 'completed':
        return Icons.check_circle_outline;
      case 'error':
        return Icons.error;
      case 'disconnected':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'connecting':
        return AppTheme.warningColor;
      case 'connected':
        return AppTheme.successColor;
      case 'processing':
        return AppTheme.infoColor;
      case 'completed':
        return AppTheme.successColor;
      case 'error':
        return AppTheme.errorColor;
      case 'disconnected':
        return AppTheme.errorColor;
      default:
        return AppTheme.textSecondary;
    }
  }
}

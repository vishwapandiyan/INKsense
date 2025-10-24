import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/session_data.dart';

class ProcessingPipelineWidget extends StatelessWidget {
  final List<ProcessingStep> steps;
  final String currentStep;
  final double overallProgress;

  const ProcessingPipelineWidget({
    super.key,
    required this.steps,
    required this.currentStep,
    required this.overallProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.settings,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Processing Pipeline',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Overall Progress
            _buildOverallProgress(context),
            
            const SizedBox(height: 24),
            
            // Processing Steps
            if (steps.isNotEmpty) ...[
              Text(
                'Processing Steps',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ...steps.map((step) => _buildStepItem(context, step)),
            ] else ...[
              _buildEmptyState(context),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOverallProgress(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Overall Progress',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              '${(overallProgress * 100).toInt()}%',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: overallProgress,
          backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Current Step: $currentStep',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
      ],
    );
  }

  Widget _buildStepItem(BuildContext context, ProcessingStep step) {
    final isActive = step.status == ProcessingStatus.inProgress;
    final isCompleted = step.status == ProcessingStatus.completed;
    final isFailed = step.status == ProcessingStatus.failed;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getStepBackgroundColor(context, step.status),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _getStepBorderColor(context, step.status),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildStepIcon(step.status),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  step.name,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _getStepTextColor(context, step.status),
                  ),
                ),
              ),
              if (isActive || isCompleted) ...[
                Text(
                  '${(step.progress * 100).toInt()}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _getStepTextColor(context, step.status),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
          
          if (isActive || isCompleted) ...[
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: step.progress,
              backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                _getStepProgressColor(context, step.status),
              ),
            ),
          ],
          
          if (step.startedAt != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  size: 14,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(width: 4),
                Text(
                  'Started: ${DateFormat('HH:mm:ss').format(step.startedAt!)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                if (step.completedAt != null) ...[
                  const SizedBox(width: 16),
                  Icon(
                    Icons.check_circle,
                    size: 14,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Completed: ${DateFormat('HH:mm:ss').format(step.completedAt!)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ],
              ],
            ),
          ],
          
          if (step.error != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.errorColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: AppTheme.errorColor.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 16,
                    color: AppTheme.errorColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step.error!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.errorColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStepIcon(ProcessingStatus status) {
    switch (status) {
      case ProcessingStatus.pending:
        return const Icon(
          Icons.radio_button_unchecked,
          size: 20,
          color: Colors.grey,
        );
      case ProcessingStatus.inProgress:
        return const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.infoColor),
          ),
        );
      case ProcessingStatus.completed:
        return const Icon(
          Icons.check_circle,
          size: 20,
          color: AppTheme.successColor,
        );
      case ProcessingStatus.failed:
        return const Icon(
          Icons.error,
          size: 20,
          color: AppTheme.errorColor,
        );
      case ProcessingStatus.skipped:
        return const Icon(
          Icons.skip_next,
          size: 20,
          color: Colors.grey,
        );
    }
  }

  Color _getStepBackgroundColor(BuildContext context, ProcessingStatus status) {
    switch (status) {
      case ProcessingStatus.pending:
        return Theme.of(context).colorScheme.surface;
      case ProcessingStatus.inProgress:
        return AppTheme.infoColor.withOpacity(0.1);
      case ProcessingStatus.completed:
        return AppTheme.successColor.withOpacity(0.1);
      case ProcessingStatus.failed:
        return AppTheme.errorColor.withOpacity(0.1);
      case ProcessingStatus.skipped:
        return Theme.of(context).colorScheme.surface;
    }
  }

  Color _getStepBorderColor(BuildContext context, ProcessingStatus status) {
    switch (status) {
      case ProcessingStatus.pending:
        return Theme.of(context).colorScheme.outline.withOpacity(0.3);
      case ProcessingStatus.inProgress:
        return AppTheme.infoColor.withOpacity(0.5);
      case ProcessingStatus.completed:
        return AppTheme.successColor.withOpacity(0.5);
      case ProcessingStatus.failed:
        return AppTheme.errorColor.withOpacity(0.5);
      case ProcessingStatus.skipped:
        return Theme.of(context).colorScheme.outline.withOpacity(0.3);
    }
  }

  Color _getStepTextColor(BuildContext context, ProcessingStatus status) {
    switch (status) {
      case ProcessingStatus.pending:
        return Theme.of(context).colorScheme.outline;
      case ProcessingStatus.inProgress:
        return AppTheme.infoColor;
      case ProcessingStatus.completed:
        return AppTheme.successColor;
      case ProcessingStatus.failed:
        return AppTheme.errorColor;
      case ProcessingStatus.skipped:
        return Theme.of(context).colorScheme.outline;
    }
  }

  Color _getStepProgressColor(BuildContext context, ProcessingStatus status) {
    switch (status) {
      case ProcessingStatus.pending:
        return Theme.of(context).colorScheme.outline;
      case ProcessingStatus.inProgress:
        return AppTheme.infoColor;
      case ProcessingStatus.completed:
        return AppTheme.successColor;
      case ProcessingStatus.failed:
        return AppTheme.errorColor;
      case ProcessingStatus.skipped:
        return Theme.of(context).colorScheme.outline;
    }
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.settings_outlined,
            size: 48,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No Processing Steps',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Processing steps will appear here once the mobile app starts analyzing documents.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/session_data.dart';

class ResultsWidget extends StatelessWidget {
  final DocumentAnalysisResult results;
  final VoidCallback? onExport;

  const ResultsWidget({
    super.key,
    required this.results,
    this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results Header
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Analysis Results',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (onExport != null)
                      ElevatedButton.icon(
                        onPressed: onExport,
                        icon: const Icon(Icons.download),
                        label: const Text('Export'),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Overall Score
                _buildOverallScore(context),
                
                const SizedBox(height: 16),
                
                // Confidence Score
                _buildConfidenceScore(context),
                
                const SizedBox(height: 16),
                
                // Processing Info
                _buildProcessingInfo(context),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Answer Results
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Answer Details',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                
                if (results.answers.isNotEmpty)
                  ...results.answers.map((answer) => _buildAnswerItem(context, answer))
                else
                  _buildEmptyAnswers(context),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOverallScore(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _getScoreColor(results.overallScore).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _getScoreColor(results.overallScore).withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.analytics,
            color: _getScoreColor(results.overallScore),
            size: 32,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overall Score',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: _getScoreColor(results.overallScore),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${(results.overallScore * 100).toStringAsFixed(1)}%',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: _getScoreColor(results.overallScore),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfidenceScore(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.psychology,
          color: Theme.of(context).colorScheme.primary,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          'Confidence: ',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text(
          '${(results.confidence * 100).toStringAsFixed(1)}%',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildProcessingInfo(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.schedule,
          color: Theme.of(context).colorScheme.outline,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          'Processed: ',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        Text(
          DateFormat('MMM dd, yyyy - HH:mm:ss').format(results.processedAt),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.outline,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildAnswerItem(BuildContext context, AnswerResult answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getAnswerBackgroundColor(context, answer.status),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _getAnswerBorderColor(context, answer.status),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question Header
          Row(
            children: [
              _getAnswerStatusIcon(answer.status),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Question ${answer.questionId}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${(answer.score * 100).toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: _getAnswerScoreColor(answer.score),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          // Question Text
          if (answer.questionText.isNotEmpty) ...[
            Text(
              answer.questionText,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
          ],
          
          // Student Answer
          if (answer.studentAnswer != null && answer.studentAnswer!.isNotEmpty) ...[
            _buildAnswerSection(
              context,
              'Student Answer',
              answer.studentAnswer!,
              Icons.person,
            ),
            const SizedBox(height: 8),
          ],
          
          // Correct Answer
          if (answer.correctAnswer != null && answer.correctAnswer!.isNotEmpty) ...[
            _buildAnswerSection(
              context,
              'Correct Answer',
              answer.correctAnswer!,
              Icons.check_circle,
            ),
            const SizedBox(height: 8),
          ],
          
          // Feedback
          if (answer.feedback != null && answer.feedback!.isNotEmpty) ...[
            _buildFeedbackSection(context, answer.feedback!),
            const SizedBox(height: 8),
          ],
          
          // Confidence
          Row(
            children: [
              Icon(
                Icons.psychology,
                size: 16,
                color: Theme.of(context).colorScheme.outline,
              ),
              const SizedBox(width: 4),
              Text(
                'Confidence: ${(answer.confidence * 100).toStringAsFixed(1)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerSection(
    BuildContext context,
    String title,
    String content,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(width: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: Text(
            content,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }

  Widget _buildFeedbackSection(BuildContext context, List<String> feedback) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.feedback,
              size: 16,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(width: 4),
            Text(
              'Feedback',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ...feedback.map((item) => Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(fontSize: 12)),
              Expanded(
                child: Text(
                  item,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildEmptyAnswers(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.quiz_outlined,
            size: 48,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No Answers Found',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No answer details are available for this analysis.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _getAnswerStatusIcon(AnswerStatus status) {
    switch (status) {
      case AnswerStatus.correct:
        return const Icon(
          Icons.check_circle,
          size: 20,
          color: AppTheme.successColor,
        );
      case AnswerStatus.incorrect:
        return const Icon(
          Icons.cancel,
          size: 20,
          color: AppTheme.errorColor,
        );
      case AnswerStatus.partiallyCorrect:
        return const Icon(
          Icons.check_circle_outline,
          size: 20,
          color: AppTheme.warningColor,
        );
      case AnswerStatus.notAnswered:
        return const Icon(
          Icons.help_outline,
          size: 20,
          color: Colors.grey,
        );
      case AnswerStatus.needsReview:
        return const Icon(
          Icons.flag,
          size: 20,
          color: AppTheme.warningColor,
        );
    }
  }

  Color _getScoreColor(double score) {
    if (score >= 0.8) return AppTheme.successColor;
    if (score >= 0.6) return AppTheme.warningColor;
    return AppTheme.errorColor;
  }

  Color _getAnswerBackgroundColor(BuildContext context, AnswerStatus status) {
    switch (status) {
      case AnswerStatus.correct:
        return AppTheme.successColor.withOpacity(0.1);
      case AnswerStatus.incorrect:
        return AppTheme.errorColor.withOpacity(0.1);
      case AnswerStatus.partiallyCorrect:
        return AppTheme.warningColor.withOpacity(0.1);
      case AnswerStatus.notAnswered:
        return Theme.of(context).colorScheme.surface;
      case AnswerStatus.needsReview:
        return AppTheme.warningColor.withOpacity(0.1);
    }
  }

  Color _getAnswerBorderColor(BuildContext context, AnswerStatus status) {
    switch (status) {
      case AnswerStatus.correct:
        return AppTheme.successColor.withOpacity(0.3);
      case AnswerStatus.incorrect:
        return AppTheme.errorColor.withOpacity(0.3);
      case AnswerStatus.partiallyCorrect:
        return AppTheme.warningColor.withOpacity(0.3);
      case AnswerStatus.notAnswered:
        return Theme.of(context).colorScheme.outline.withOpacity(0.2);
      case AnswerStatus.needsReview:
        return AppTheme.warningColor.withOpacity(0.3);
    }
  }

  Color _getAnswerScoreColor(double score) {
    if (score >= 0.8) return AppTheme.successColor;
    if (score >= 0.6) return AppTheme.warningColor;
    return AppTheme.errorColor;
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';

/// SuggestionCard widget matching PRD card anatomy
/// Displays title, context snippet, action chips, and status indicator
class SuggestionCardWidget extends StatelessWidget {
  final SuggestionCard card;
  final Function(SuggestionCard, String)? onActionTap;
  final VoidCallback? onCardTap;

  const SuggestionCardWidget({
    super.key,
    required this.card,
    this.onActionTap,
    this.onCardTap,
  });

  /// Get status color based on card status
  Color _getStatusColor() {
    switch (card.status.toUpperCase()) {
      case 'OPEN':
        return Colors.blue;
      case 'ACCEPTED':
        return Colors.green;
      case 'DISMISSED':
        return Colors.grey;
      case 'EXPIRED':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// Get status icon based on card status
  IconData _getStatusIcon() {
    switch (card.status.toUpperCase()) {
      case 'OPEN':
        return Icons.circle;
      case 'ACCEPTED':
        return Icons.check_circle;
      case 'DISMISSED':
        return Icons.cancel;
      case 'EXPIRED':
        return Icons.schedule;
      default:
        return Icons.circle;
    }
  }

  /// Parse context JSON to extract readable information
  Map<String, dynamic>? _parseContext() {
    if (card.context == null || card.context!.isEmpty) {
      return null;
    }
    try {
      return jsonDecode(card.context!) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// Build context snippet text
  String _buildContextSnippet() {
    final context = _parseContext();
    if (context != null) {
      // Extract relevant info from context JSON
      // Context format: { routineId, routineSnapshot, forecastWindow, severity }
      final buffer = StringBuffer();
      
      if (context.containsKey('forecastWindow')) {
        final window = context['forecastWindow'];
        if (window is Map) {
          buffer.write('Weather: ');
          if (window.containsKey('start') && window.containsKey('end')) {
            buffer.write('${window['start']} - ${window['end']}');
          }
        } else if (window is String) {
          buffer.write('Weather: $window');
        }
      }
      
      if (context.containsKey('routineSnapshot')) {
        final routine = context['routineSnapshot'];
        if (routine is Map) {
          if (buffer.isNotEmpty) buffer.write('. ');
          if (routine.containsKey('walkDistanceKm')) {
            buffer.write('Walk ${routine['walkDistanceKm']}km');
          }
        }
      }
      
      if (buffer.isNotEmpty) {
        return buffer.toString();
      }
    }
    
    // Fallback: use title or default message
    if (card.title != null && card.title!.isNotEmpty) {
      return card.title!;
    }
    
    return 'No additional context available';
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final statusIcon = _getStatusIcon();
    final contextSnippet = _buildContextSnippet();
    final isOpen = card.status.toUpperCase() == 'OPEN';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: InkWell(
        onTap: onCardTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with title and status indicator
              Row(
                children: [
                  Expanded(
                    child: Text(
                      card.title ?? 'Suggestion',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Status indicator
                  CircleAvatar(
                    radius: 8,
                    backgroundColor: statusColor,
                    child: Icon(
                      statusIcon,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // Context snippet
              Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      contextSnippet,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Action chips (only show if card is OPEN)
              if (isOpen && onActionTap != null)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('Earlier'),
                      selected: false,
                      onSelected: (selected) {
                        if (selected) {
                          onActionTap!(card, 'EARLIER');
                        }
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Indoor'),
                      selected: false,
                      onSelected: (selected) {
                        if (selected) {
                          onActionTap!(card, 'INDOOR');
                        }
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Skip'),
                      selected: false,
                      onSelected: (selected) {
                        if (selected) {
                          onActionTap!(card, 'SKIP');
                        }
                      },
                    ),
                  ],
                ),
              
              // Show status text if not OPEN
              if (!isOpen)
                Text(
                  'Status: ${card.status}',
                  style: TextStyle(
                    fontSize: 12,
                    color: statusColor,
                    fontStyle: FontStyle.italic,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}


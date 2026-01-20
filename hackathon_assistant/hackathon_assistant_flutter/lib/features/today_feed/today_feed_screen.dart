import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';
import '../../core/repositories/feed_repository.dart';
import 'widgets/suggestion_card.dart';

/// Today Feed screen displaying negotiation cards
/// Matches PRD Section 5 - Today Feed
class TodayFeedScreen extends ConsumerStatefulWidget {
  const TodayFeedScreen({super.key});

  @override
  ConsumerState<TodayFeedScreen> createState() => _TodayFeedScreenState();
}

class _TodayFeedScreenState extends ConsumerState<TodayFeedScreen> {
  List<SuggestionCard> _cards = [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _hasRoutines = true; // TODO: Check if user has routines

  @override
  void initState() {
    super.initState();
    _loadFeed();
  }

  Future<void> _loadFeed() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final repository = ref.read(feedRepositoryProvider);
      final cards = await repository.getTodayFeed();
      
      setState(() {
        _cards = cards;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _handleActionTap(SuggestionCard card, String actionType) async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Action'),
        content: Text('Are you sure you want to $actionType this suggestion?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      final repository = ref.read(feedRepositoryProvider);
      
      // Build payload based on action type
      Map<String, dynamic>? payload;
      if (actionType == 'EARLIER') {
        // Show pace selection dialog
        final pace = await _showPaceSelectionDialog();
        if (pace == null) return;
        payload = {'pace': pace};
      } else if (actionType == 'INDOOR') {
        payload = {'minutes': 30}; // Default indoor activity duration
      } else if (actionType == 'SKIP') {
        payload = null; // Skip doesn't need payload
      }

      await repository.actOnSuggestion(
        suggestionId: card.id!,
        actionType: actionType,
        payload: payload,
      );

      // Optimistically update card status
      setState(() {
        _cards = _cards.map((c) {
          if (c.id == card.id) {
            return c.copyWith(status: 'ACCEPTED');
          }
          return c;
        }).toList();
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Action $actionType completed successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to process action: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<String?> _showPaceSelectionDialog() async {
    return await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Pace'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Slow'),
              onTap: () => Navigator.of(context).pop('SLOW'),
            ),
            ListTile(
              title: const Text('Normal'),
              onTap: () => Navigator.of(context).pop('NORMAL'),
            ),
            ListTile(
              title: const Text('Fast'),
              onTap: () => Navigator.of(context).pop('FAST'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleCardTap(SuggestionCard card) {
    // Navigate to detail screen (to be implemented)
    // For now, show a dialog with card details
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(card.title ?? 'Suggestion Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Type: ${card.type}'),
              Text('Status: ${card.status}'),
              if (card.context != null) ...[
                const SizedBox(height: 8),
                const Text('Context:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(card.context!),
              ],
              if (card.createdAt != null) ...[
                const SizedBox(height: 8),
                Text('Created: ${card.createdAt}'),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    if (!_hasRoutines) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_task,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Add routine to get started',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Create a routine in Settings to receive suggestions',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    } else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No suggestions right now',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Check back later for new suggestions',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Today'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadFeed,
            tooltip: 'Refresh feed',
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : _errorMessage != null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading feed',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.red[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadFeed,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                : _cards.isEmpty
                    ? _buildEmptyState()
                    : RefreshIndicator(
                        onRefresh: _loadFeed,
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: _cards.length,
                          itemBuilder: (context, index) {
                            final card = _cards[index];
                            return SuggestionCardWidget(
                              card: card,
                              onActionTap: _handleActionTap,
                              onCardTap: () => _handleCardTap(card),
                            );
                          },
                        ),
                      ),
      ),
    );
  }
}


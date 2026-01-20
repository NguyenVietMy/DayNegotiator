import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/repositories/demo_weather_repository.dart';

/// Screen for managing demo weather override
/// Allows setting fake weather data for testing/demo purposes
class DemoWeatherScreen extends ConsumerStatefulWidget {
  const DemoWeatherScreen({super.key});

  @override
  ConsumerState<DemoWeatherScreen> createState() => _DemoWeatherScreenState();
}

class _DemoWeatherScreenState extends ConsumerState<DemoWeatherScreen> {
  String _selectedPrecip = 'HEAVY';
  DateTime _selectedStartDate = DateTime.now();
  TimeOfDay _selectedStartTime = const TimeOfDay(hour: 16, minute: 0);
  TimeOfDay _selectedEndTime = const TimeOfDay(hour: 18, minute: 0);
  bool _isLoading = false;
  bool _overrideActive = false;

  final List<String> _precipOptions = ['HEAVY', 'MODERATE', 'LIGHT', 'NONE'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo Weather Override'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.orange.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.orange.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Demo Mode',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This feature allows you to set fake weather data for testing and demos. '
                      'The override takes precedence over real weather API calls.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_overrideActive)
              Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green.shade700),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Weather override is active',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (_overrideActive) const SizedBox(height: 24),
            _buildPrecipitationSelector(),
            const SizedBox(height: 24),
            _buildDateSelector(),
            const SizedBox(height: 24),
            _buildTimeRangeSelector(),
            const SizedBox(height: 32),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildPrecipitationSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Precipitation Level',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: _precipOptions
              .map((precip) => ButtonSegment<String>(
                    value: precip,
                    label: Text(precip),
                  ))
              .toList(),
          selected: {_selectedPrecip},
          onSelectionChanged: (Set<String> newSelection) {
            setState(() {
              _selectedPrecip = newSelection.first;
            });
          },
        ),
      ],
    );
  }

  Widget _buildDateSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ListTile(
          title: Text(
            '${_selectedStartDate.year}-${_selectedStartDate.month.toString().padLeft(2, '0')}-${_selectedStartDate.day.toString().padLeft(2, '0')}',
            style: const TextStyle(fontSize: 18),
          ),
          trailing: const Icon(Icons.calendar_today),
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _selectedStartDate,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 7)),
            );
            if (picked != null) {
              setState(() {
                _selectedStartDate = picked;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildTimeRangeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Time Range',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ListTile(
                title: const Text('Start Time'),
                subtitle: Text(
                  _selectedStartTime.format(context),
                  style: const TextStyle(fontSize: 18),
                ),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: _selectedStartTime,
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedStartTime = picked;
                      // Ensure end time is after start time
                      if (_selectedEndTime.hour < _selectedStartTime.hour ||
                          (_selectedEndTime.hour == _selectedStartTime.hour &&
                              _selectedEndTime.minute <=
                                  _selectedStartTime.minute)) {
                        _selectedEndTime = TimeOfDay(
                          hour: _selectedStartTime.hour + 1,
                          minute: _selectedStartTime.minute,
                        );
                      }
                    });
                  }
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ListTile(
                title: const Text('End Time'),
                subtitle: Text(
                  _selectedEndTime.format(context),
                  style: const TextStyle(fontSize: 18),
                ),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: _selectedEndTime,
                  );
                  if (picked != null) {
                    // Validate end time is after start time
                    if (picked.hour > _selectedStartTime.hour ||
                        (picked.hour == _selectedStartTime.hour &&
                            picked.minute > _selectedStartTime.minute)) {
                      setState(() {
                        _selectedEndTime = picked;
                      });
                    } else {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'End time must be after start time',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          onPressed: _isLoading ? null : _setOverride,
          icon: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.cloud_upload),
          label: Text(_overrideActive ? 'Update Override' : 'Set Override'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
        if (_overrideActive) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _isLoading ? null : _removeOverride,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Remove Override'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _setOverride() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final start = DateTime(
        _selectedStartDate.year,
        _selectedStartDate.month,
        _selectedStartDate.day,
        _selectedStartTime.hour,
        _selectedStartTime.minute,
      );
      final end = DateTime(
        _selectedStartDate.year,
        _selectedStartDate.month,
        _selectedStartDate.day,
        _selectedEndTime.hour,
        _selectedEndTime.minute,
      );

      if (end.isBefore(start) || end.isAtSameMomentAs(start)) {
        throw Exception('End time must be after start time');
      }

      final repository = ref.read(demoWeatherRepositoryProvider);
      await repository.setWeatherOverride(
        precip: _selectedPrecip,
        start: start,
        end: end,
      );

      setState(() {
        _overrideActive = true;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Weather override set: $_selectedPrecip from ${_selectedStartTime.format(context)} to ${_selectedEndTime.format(context)}',
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  Future<void> _removeOverride() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final repository = ref.read(demoWeatherRepositoryProvider);
      await repository.removeWeatherOverride();

      setState(() {
        _overrideActive = false;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Weather override removed'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }
}


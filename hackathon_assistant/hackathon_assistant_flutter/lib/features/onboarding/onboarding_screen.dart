import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';
import '../../core/repositories/profile_repository.dart';

/// Onboarding screen for initial user setup
/// Matches PRD Section 9 - Screen 1
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Form fields
  String _timezone = '';
  TimeOfDay? _wakeTime;
  TimeOfDay? _sleepTime;
  double? _locationLat;
  double? _locationLng;
  String? _locationCity;
  bool _weekendModeEnabled = false;
  bool _nightQuietEnabled = false;
  String? _weekendDelayStartTime;
  String? _quietHoursStart;
  String? _quietHoursEnd;

  // Routine fields
  double _walkDistanceKm = 3.0;
  TimeOfDay? _routineWindowStart;
  TimeOfDay? _routineWindowEnd;

  bool _isLoading = false;
  bool _isLoadingLocation = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
    _initializeTimezone();
  }

  Future<void> _initializeTimezone() async {
    tz.initializeTimeZones();
    final location = tz.getLocation(tz.local.name);
    setState(() {
      _timezone = location.name;
    });
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoadingLocation = true;
    });

    try {
      // Request location permissions
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location services are disabled')),
          );
        }
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Location permissions are denied')),
            );
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Location permissions are permanently denied')),
          );
        }
        return;
      }

      // Try to get current position with timeout for emulator compatibility
      Position? position;
      
      try {
        // First try to get current position with lower accuracy (faster on emulator)
        position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low, // Lower accuracy = faster on emulator
            timeLimit: Duration(seconds: 10), // Shorter timeout
          ),
        ).timeout(
          const Duration(seconds: 12),
          onTimeout: () {
            throw TimeoutException(
              'Location request timed out',
              const Duration(seconds: 12),
            );
          },
        );
      } catch (e) {
        // If getCurrentPosition fails, try last known position as fallback
        position = await Geolocator.getLastKnownPosition();
      }
      
      // If still no position, try last known position one more time
      if (position == null) {
        position = await Geolocator.getLastKnownPosition();
      }
      
      // If still no position, throw error
      if (position == null) {
        throw Exception(
          'Unable to get location. Please ensure:\n'
          '1. Location services are enabled in emulator settings\n'
          '2. A mock location is set in Extended Controls → Location\n'
          '3. Location permission is granted to the app',
        );
      }

      // Reverse geocode to get city name
      final finalPosition = position!; // Safe to use ! here since we checked null above
      List<Placemark> placemarks = await placemarkFromCoordinates(
        finalPosition.latitude,
        finalPosition.longitude,
      );

      String? city;
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        city = place.locality ??
            place.subAdministrativeArea ??
            place.administrativeArea;
      }

      setState(() {
        _locationLat = finalPosition.latitude;
        _locationLng = finalPosition.longitude;
        _locationCity = city;
        _isLoadingLocation = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingLocation = false;
      });
      if (mounted) {
        String errorMessage = 'Failed to get location';
        if (e is TimeoutException) {
          errorMessage = 'Location request timed out. If using an emulator, please set a mock location in the emulator settings (three dots menu → Location).';
        } else if (e.toString().contains('permission')) {
          errorMessage = 'Location permission denied. Please enable location permissions in app settings.';
        } else {
          errorMessage = 'Failed to get location: ${e.toString()}';
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            duration: const Duration(seconds: 5),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _selectTime(
    BuildContext context,
    TimeOfDay? initialTime,
    Function(TimeOfDay) onTimeSelected,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime ?? const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null) {
      onTimeSelected(picked);
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  // Calculate progress (0.0 to 1.0)
  double _calculateProgress() {
    int completed = 0;
    int total = 6; // timezone, location, routine window, wake/sleep times, modes

    if (_timezone.isNotEmpty) completed++;
    if (_locationLat != null && _locationLng != null) completed++;
    if (_routineWindowStart != null && _routineWindowEnd != null) completed++;
    if (_wakeTime != null) completed++;
    if (_sleepTime != null) completed++;
    if (_weekendModeEnabled || _nightQuietEnabled) completed++;

    return completed / total;
  }

  // Validate timezone against known timezones
  bool _isValidTimezone(String timezone) {
    try {
      tz.getLocation(timezone);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Validate form with comprehensive checks
  bool _validateForm() {
    // Validate timezone
    if (_timezone.isEmpty || !_isValidTimezone(_timezone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please ensure timezone is valid')),
      );
      return false;
    }

    // Validate routine window if provided
    if (_routineWindowStart != null && _routineWindowEnd != null) {
      final startMinutes =
          _routineWindowStart!.hour * 60 + _routineWindowStart!.minute;
      final endMinutes =
          _routineWindowEnd!.hour * 60 + _routineWindowEnd!.minute;

      if (startMinutes >= endMinutes) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Routine window start must be before end')),
        );
        return false;
      }
    }

    // Validate walk distance
    if (_walkDistanceKm < 0 || _walkDistanceKm > 50) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Walk distance must be between 0 and 50 km')),
      );
      return false;
    }

    // Validate location if provided
    if (_locationLat != null && _locationLng != null) {
      if (_locationLat! < -90 ||
          _locationLat! > 90 ||
          _locationLng! < -180 ||
          _locationLng! > 180) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid location coordinates')),
        );
        return false;
      }
    }

    return true;
  }

  Future<void> _submitForm({bool skip = false}) async {
    if (!skip && !_validateForm()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final repository = ref.read(profileRepositoryProvider);

      // Build request - minimal if skip, full otherwise
      final request = ProfileSetupRequest(
        timezone: _timezone.isNotEmpty ? _timezone : 'UTC',
        wakeTime: skip ? null : (_wakeTime != null ? _formatTimeOfDay(_wakeTime!) : null),
        sleepTime: skip ? null : (_sleepTime != null ? _formatTimeOfDay(_sleepTime!) : null),
        weekendModeEnabled: skip ? false : _weekendModeEnabled,
        nightQuietEnabled: skip ? false : _nightQuietEnabled,
        weekendDelayStartTime: skip ? null : _weekendDelayStartTime,
        quietHoursStart: skip ? null : _quietHoursStart,
        quietHoursEnd: skip ? null : _quietHoursEnd,
        location: skip
            ? null
            : ((_locationLat != null && _locationLng != null)
                ? ProfileLocation(
                    lat: _locationLat!,
                    lng: _locationLng!,
                    city: _locationCity,
                  )
                : null),
        routine: skip
            ? null
            : ((_routineWindowStart != null && _routineWindowEnd != null)
                ? RoutineSetup(
                    type: 'WALK',
                    walkDistanceKm: _walkDistanceKm,
                    windowStart: _formatTimeOfDay(_routineWindowStart!),
                    windowEnd: _formatTimeOfDay(_routineWindowEnd!),
                  )
                : null),
      );

      await repository.setupProfile(request);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(skip
                ? 'Minimal profile saved. You can update it later in Settings.'
                : 'Profile saved successfully!'),
            duration: const Duration(seconds: 2),
          ),
        );
        context.go('/today-feed');
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = 'Failed to setup profile';
        if (e.toString().contains('Connection refused') ||
            e.toString().contains('SocketException')) {
          errorMessage =
              'Cannot connect to server. Please ensure the Serverpod server is running on port 8080.';
        } else {
          errorMessage = 'Error: $e';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showHelpDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Future<void> _showManualLocationDialog() async {
    final latController = TextEditingController(
      text: _locationLat?.toStringAsFixed(4) ?? '',
    );
    final lngController = TextEditingController(
      text: _locationLng?.toStringAsFixed(4) ?? '',
    );

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enter Location Manually'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter latitude and longitude coordinates.\n\n'
              'Example: San Francisco\n'
              'Lat: 37.7749\n'
              'Lng: -122.4194',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: latController,
              decoration: const InputDecoration(
                labelText: 'Latitude',
                hintText: '37.7749',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: lngController,
              decoration: const InputDecoration(
                labelText: 'Longitude',
                hintText: '-122.4194',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result == true) {
      final lat = double.tryParse(latController.text);
      final lng = double.tryParse(lngController.text);

      if (lat == null || lng == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please enter valid latitude and longitude values'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      if (lat < -90 || lat > 90 || lng < -180 || lng > 180) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Latitude must be between -90 and 90. Longitude must be between -180 and 180.'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      // Try to get city name from coordinates
      String? city;
      try {
        final placemarks = await placemarkFromCoordinates(lat, lng);
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          city = place.locality ??
              place.subAdministrativeArea ??
              place.administrativeArea;
        }
      } catch (e) {
        // If geocoding fails, just continue without city name
      }

      setState(() {
        _locationLat = lat;
        _locationLng = lng;
        _locationCity = city;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Location saved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  Widget _buildHelpIcon(String title, String message) {
    return IconButton(
      icon: const Icon(Icons.help_outline, size: 20),
      onPressed: () => _showHelpDialog(title, message),
      tooltip: 'Help',
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
    String? helpTitle,
    String? helpMessage,
  }) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (helpTitle != null && helpMessage != null)
                    _buildHelpIcon(helpTitle, helpMessage),
                ],
              ),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _calculateProgress();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup Your Profile'),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : () => _submitForm(skip: true),
            child: const Text('Skip'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // Progress indicator
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Setup Progress',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            ),
            // Scrollable form content
            Expanded(
              child: Scrollbar(
                controller: _scrollController,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Timezone
                      _buildSectionCard(
                        title: 'Timezone',
                        helpTitle: 'Timezone',
                        helpMessage:
                            'Your timezone is used to schedule notifications and time blocks at the correct local time.',
                        children: [
                          Text(
                            _timezone.isEmpty ? 'Detecting...' : _timezone,
                            style: TextStyle(
                              fontSize: 16,
                              color: _timezone.isEmpty
                                  ? Colors.grey
                                  : Colors.black87,
                            ),
                          ),
                        ],
                      ),

                      // Sleep/Wake Times
                      _buildSectionCard(
                        title: 'Sleep & Wake Times',
                        helpTitle: 'Sleep & Wake Times',
                        helpMessage:
                            'Set your typical wake and sleep times. These help the app avoid sending notifications during your rest hours.',
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: ListTile(
                                  title: const Text('Wake Time'),
                                  subtitle: Text(_wakeTime != null
                                      ? _formatTimeOfDay(_wakeTime!)
                                      : 'Not set'),
                                  trailing: const Icon(Icons.access_time),
                                  onTap: () => _selectTime(
                                    context,
                                    _wakeTime,
                                    (time) => setState(() => _wakeTime = time),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ListTile(
                                  title: const Text('Sleep Time'),
                                  subtitle: Text(_sleepTime != null
                                      ? _formatTimeOfDay(_sleepTime!)
                                      : 'Not set'),
                                  trailing: const Icon(Icons.access_time),
                                  onTap: () => _selectTime(
                                    context,
                                    _sleepTime,
                                    (time) => setState(() => _sleepTime = time),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Location
                      _buildSectionCard(
                        title: 'Location',
                        helpTitle: 'Location',
                        helpMessage:
                            'Your location is used to fetch weather forecasts for your walk routines. This enables weather-based suggestions.',
                        children: [
                          if (_locationLat != null && _locationLng != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Lat: ${_locationLat!.toStringAsFixed(4)}, Lng: ${_locationLng!.toStringAsFixed(4)}',
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  if (_locationCity != null)
                                    Text(
                                      'City: $_locationCity',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _isLoadingLocation
                                      ? null
                                      : _getCurrentLocation,
                                  icon: _isLoadingLocation
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.location_on),
                                  label: const Text('Get Current Location'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                onPressed: _isLoadingLocation
                                    ? null
                                    : _showManualLocationDialog,
                                icon: const Icon(Icons.edit_location),
                                tooltip: 'Enter location manually',
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Walk Routine
                      _buildSectionCard(
                        title: 'Walk Routine',
                        helpTitle: 'Walk Routine',
                        helpMessage:
                            'Set up your default walk routine. The app will suggest adjustments when weather conflicts with your planned walk time.',
                        children: [
                          Text(
                            'Distance: ${_walkDistanceKm.toStringAsFixed(1)} km',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Slider(
                            value: _walkDistanceKm,
                            min: 0.0,
                            max: 50.0,
                            divisions: 100,
                            label: '${_walkDistanceKm.toStringAsFixed(1)} km',
                            onChanged: (value) {
                              setState(() => _walkDistanceKm = value);
                            },
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: ListTile(
                                  title: const Text('Window Start'),
                                  subtitle: Text(_routineWindowStart != null
                                      ? _formatTimeOfDay(_routineWindowStart!)
                                      : 'Not set'),
                                  trailing: const Icon(Icons.access_time),
                                  onTap: () => _selectTime(
                                    context,
                                    _routineWindowStart,
                                    (time) =>
                                        setState(() => _routineWindowStart = time),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ListTile(
                                  title: const Text('Window End'),
                                  subtitle: Text(_routineWindowEnd != null
                                      ? _formatTimeOfDay(_routineWindowEnd!)
                                      : 'Not set'),
                                  trailing: const Icon(Icons.access_time),
                                  onTap: () => _selectTime(
                                    context,
                                    _routineWindowEnd,
                                    (time) =>
                                        setState(() => _routineWindowEnd = time),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_routineWindowStart != null &&
                              _routineWindowEnd != null &&
                              _routineWindowStart!.hour * 60 +
                                      _routineWindowStart!.minute >=
                                  _routineWindowEnd!.hour * 60 +
                                      _routineWindowEnd!.minute)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Row(
                                children: [
                                  const Icon(Icons.error_outline,
                                      color: Colors.red, size: 20),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Text(
                                      'Window start must be before end',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),

                      // Mode Toggles
                      _buildSectionCard(
                        title: 'Preferences',
                        helpTitle: 'Preferences',
                        helpMessage:
                            'Customize when you receive notifications. Weekend mode delays productivity nudges, and quiet mode suppresses non-urgent alerts at night.',
                        children: [
                          SwitchListTile(
                            title: const Text('Weekend Mode'),
                            subtitle: const Text(
                                'Delay productivity nudges on weekends'),
                            value: _weekendModeEnabled,
                            onChanged: (value) {
                              setState(() => _weekendModeEnabled = value);
                            },
                          ),
                          SwitchListTile(
                            title: const Text('Night Quiet Mode'),
                            subtitle: const Text(
                                'Suppress non-urgent notifications at night'),
                            value: _nightQuietEnabled,
                            onChanged: (value) {
                              setState(() => _nightQuietEnabled = value);
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Submit Button
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : () => _submitForm(),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Text('Save Profile'),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }
}

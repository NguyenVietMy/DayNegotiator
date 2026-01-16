/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'profile_location.dart' as _i2;
import 'routine_setup.dart' as _i3;
import 'package:hackathon_assistant_server/src/generated/protocol.dart' as _i4;

abstract class ProfileSetupRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ProfileSetupRequest._({
    required this.timezone,
    this.wakeTime,
    this.sleepTime,
    this.weekendModeEnabled,
    this.nightQuietEnabled,
    this.weekendDelayStartTime,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.location,
    this.routine,
  });

  factory ProfileSetupRequest({
    required String timezone,
    String? wakeTime,
    String? sleepTime,
    bool? weekendModeEnabled,
    bool? nightQuietEnabled,
    String? weekendDelayStartTime,
    String? quietHoursStart,
    String? quietHoursEnd,
    _i2.ProfileLocation? location,
    _i3.RoutineSetup? routine,
  }) = _ProfileSetupRequestImpl;

  factory ProfileSetupRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileSetupRequest(
      timezone: jsonSerialization['timezone'] as String,
      wakeTime: jsonSerialization['wakeTime'] as String?,
      sleepTime: jsonSerialization['sleepTime'] as String?,
      weekendModeEnabled: jsonSerialization['weekendModeEnabled'] as bool?,
      nightQuietEnabled: jsonSerialization['nightQuietEnabled'] as bool?,
      weekendDelayStartTime:
          jsonSerialization['weekendDelayStartTime'] as String?,
      quietHoursStart: jsonSerialization['quietHoursStart'] as String?,
      quietHoursEnd: jsonSerialization['quietHoursEnd'] as String?,
      location: jsonSerialization['location'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.ProfileLocation>(
              jsonSerialization['location'],
            ),
      routine: jsonSerialization['routine'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.RoutineSetup>(
              jsonSerialization['routine'],
            ),
    );
  }

  /// IANA timezone string
  String timezone;

  /// Wake time in HH:mm format
  String? wakeTime;

  /// Sleep time in HH:mm format
  String? sleepTime;

  /// Weekend mode enabled flag
  bool? weekendModeEnabled;

  /// Night quiet mode enabled flag
  bool? nightQuietEnabled;

  /// Weekend delay start time in HH:mm format
  String? weekendDelayStartTime;

  /// Quiet hours start in HH:mm format
  String? quietHoursStart;

  /// Quiet hours end in HH:mm format
  String? quietHoursEnd;

  /// Location data
  _i2.ProfileLocation? location;

  /// Optional routine setup (for walk routine)
  _i3.RoutineSetup? routine;

  /// Returns a shallow copy of this [ProfileSetupRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProfileSetupRequest copyWith({
    String? timezone,
    String? wakeTime,
    String? sleepTime,
    bool? weekendModeEnabled,
    bool? nightQuietEnabled,
    String? weekendDelayStartTime,
    String? quietHoursStart,
    String? quietHoursEnd,
    _i2.ProfileLocation? location,
    _i3.RoutineSetup? routine,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileSetupRequest',
      'timezone': timezone,
      if (wakeTime != null) 'wakeTime': wakeTime,
      if (sleepTime != null) 'sleepTime': sleepTime,
      if (weekendModeEnabled != null) 'weekendModeEnabled': weekendModeEnabled,
      if (nightQuietEnabled != null) 'nightQuietEnabled': nightQuietEnabled,
      if (weekendDelayStartTime != null)
        'weekendDelayStartTime': weekendDelayStartTime,
      if (quietHoursStart != null) 'quietHoursStart': quietHoursStart,
      if (quietHoursEnd != null) 'quietHoursEnd': quietHoursEnd,
      if (location != null) 'location': location?.toJson(),
      if (routine != null) 'routine': routine?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileSetupRequest',
      'timezone': timezone,
      if (wakeTime != null) 'wakeTime': wakeTime,
      if (sleepTime != null) 'sleepTime': sleepTime,
      if (weekendModeEnabled != null) 'weekendModeEnabled': weekendModeEnabled,
      if (nightQuietEnabled != null) 'nightQuietEnabled': nightQuietEnabled,
      if (weekendDelayStartTime != null)
        'weekendDelayStartTime': weekendDelayStartTime,
      if (quietHoursStart != null) 'quietHoursStart': quietHoursStart,
      if (quietHoursEnd != null) 'quietHoursEnd': quietHoursEnd,
      if (location != null) 'location': location?.toJsonForProtocol(),
      if (routine != null) 'routine': routine?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileSetupRequestImpl extends ProfileSetupRequest {
  _ProfileSetupRequestImpl({
    required String timezone,
    String? wakeTime,
    String? sleepTime,
    bool? weekendModeEnabled,
    bool? nightQuietEnabled,
    String? weekendDelayStartTime,
    String? quietHoursStart,
    String? quietHoursEnd,
    _i2.ProfileLocation? location,
    _i3.RoutineSetup? routine,
  }) : super._(
         timezone: timezone,
         wakeTime: wakeTime,
         sleepTime: sleepTime,
         weekendModeEnabled: weekendModeEnabled,
         nightQuietEnabled: nightQuietEnabled,
         weekendDelayStartTime: weekendDelayStartTime,
         quietHoursStart: quietHoursStart,
         quietHoursEnd: quietHoursEnd,
         location: location,
         routine: routine,
       );

  /// Returns a shallow copy of this [ProfileSetupRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProfileSetupRequest copyWith({
    String? timezone,
    Object? wakeTime = _Undefined,
    Object? sleepTime = _Undefined,
    Object? weekendModeEnabled = _Undefined,
    Object? nightQuietEnabled = _Undefined,
    Object? weekendDelayStartTime = _Undefined,
    Object? quietHoursStart = _Undefined,
    Object? quietHoursEnd = _Undefined,
    Object? location = _Undefined,
    Object? routine = _Undefined,
  }) {
    return ProfileSetupRequest(
      timezone: timezone ?? this.timezone,
      wakeTime: wakeTime is String? ? wakeTime : this.wakeTime,
      sleepTime: sleepTime is String? ? sleepTime : this.sleepTime,
      weekendModeEnabled: weekendModeEnabled is bool?
          ? weekendModeEnabled
          : this.weekendModeEnabled,
      nightQuietEnabled: nightQuietEnabled is bool?
          ? nightQuietEnabled
          : this.nightQuietEnabled,
      weekendDelayStartTime: weekendDelayStartTime is String?
          ? weekendDelayStartTime
          : this.weekendDelayStartTime,
      quietHoursStart: quietHoursStart is String?
          ? quietHoursStart
          : this.quietHoursStart,
      quietHoursEnd: quietHoursEnd is String?
          ? quietHoursEnd
          : this.quietHoursEnd,
      location: location is _i2.ProfileLocation?
          ? location
          : this.location?.copyWith(),
      routine: routine is _i3.RoutineSetup?
          ? routine
          : this.routine?.copyWith(),
    );
  }
}

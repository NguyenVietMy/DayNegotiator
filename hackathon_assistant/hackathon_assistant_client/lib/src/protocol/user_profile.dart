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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class UserProfile implements _i1.SerializableModel {
  UserProfile._({
    this.id,
    required this.userId,
    required this.timezone,
    this.wakeTime,
    this.sleepTime,
    this.weekendModeEnabled,
    this.nightQuietEnabled,
    this.weekendDelayStartTime,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.locationLat,
    this.locationLng,
    this.locationCity,
    this.demoModeEnabled,
    this.createdAt,
    this.updatedAt,
  });

  factory UserProfile({
    int? id,
    required String userId,
    required String timezone,
    String? wakeTime,
    String? sleepTime,
    bool? weekendModeEnabled,
    bool? nightQuietEnabled,
    String? weekendDelayStartTime,
    String? quietHoursStart,
    String? quietHoursEnd,
    double? locationLat,
    double? locationLng,
    String? locationCity,
    bool? demoModeEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      timezone: jsonSerialization['timezone'] as String,
      wakeTime: jsonSerialization['wakeTime'] as String?,
      sleepTime: jsonSerialization['sleepTime'] as String?,
      weekendModeEnabled: jsonSerialization['weekendModeEnabled'] as bool?,
      nightQuietEnabled: jsonSerialization['nightQuietEnabled'] as bool?,
      weekendDelayStartTime:
          jsonSerialization['weekendDelayStartTime'] as String?,
      quietHoursStart: jsonSerialization['quietHoursStart'] as String?,
      quietHoursEnd: jsonSerialization['quietHoursEnd'] as String?,
      locationLat: (jsonSerialization['locationLat'] as num?)?.toDouble(),
      locationLng: (jsonSerialization['locationLng'] as num?)?.toDouble(),
      locationCity: jsonSerialization['locationCity'] as String?,
      demoModeEnabled: jsonSerialization['demoModeEnabled'] as bool?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// Unique identifier (auto-generated)
  int? id;

  /// User ID from authentication system
  String userId;

  /// IANA timezone string (required)
  String timezone;

  /// Wake time in HH:mm format
  String? wakeTime;

  /// Sleep time in HH:mm format
  String? sleepTime;

  /// Weekend mode enabled flag
  bool? weekendModeEnabled;

  /// Night quiet mode enabled flag
  bool? nightQuietEnabled;

  /// Weekend delay start time in HH:mm format (default "10:00")
  String? weekendDelayStartTime;

  /// Quiet hours start in HH:mm format (default "22:00")
  String? quietHoursStart;

  /// Quiet hours end in HH:mm format (default "07:00")
  String? quietHoursEnd;

  /// Location latitude (nullable)
  double? locationLat;

  /// Location longitude (nullable)
  double? locationLng;

  /// Location city name (nullable)
  String? locationCity;

  /// Demo mode enabled flag (for weather override)
  bool? demoModeEnabled;

  /// Timestamp when record was created
  DateTime? createdAt;

  /// Timestamp when record was last updated
  DateTime? updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserProfile copyWith({
    int? id,
    String? userId,
    String? timezone,
    String? wakeTime,
    String? sleepTime,
    bool? weekendModeEnabled,
    bool? nightQuietEnabled,
    String? weekendDelayStartTime,
    String? quietHoursStart,
    String? quietHoursEnd,
    double? locationLat,
    double? locationLng,
    String? locationCity,
    bool? demoModeEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userId': userId,
      'timezone': timezone,
      if (wakeTime != null) 'wakeTime': wakeTime,
      if (sleepTime != null) 'sleepTime': sleepTime,
      if (weekendModeEnabled != null) 'weekendModeEnabled': weekendModeEnabled,
      if (nightQuietEnabled != null) 'nightQuietEnabled': nightQuietEnabled,
      if (weekendDelayStartTime != null)
        'weekendDelayStartTime': weekendDelayStartTime,
      if (quietHoursStart != null) 'quietHoursStart': quietHoursStart,
      if (quietHoursEnd != null) 'quietHoursEnd': quietHoursEnd,
      if (locationLat != null) 'locationLat': locationLat,
      if (locationLng != null) 'locationLng': locationLng,
      if (locationCity != null) 'locationCity': locationCity,
      if (demoModeEnabled != null) 'demoModeEnabled': demoModeEnabled,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required String userId,
    required String timezone,
    String? wakeTime,
    String? sleepTime,
    bool? weekendModeEnabled,
    bool? nightQuietEnabled,
    String? weekendDelayStartTime,
    String? quietHoursStart,
    String? quietHoursEnd,
    double? locationLat,
    double? locationLng,
    String? locationCity,
    bool? demoModeEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         timezone: timezone,
         wakeTime: wakeTime,
         sleepTime: sleepTime,
         weekendModeEnabled: weekendModeEnabled,
         nightQuietEnabled: nightQuietEnabled,
         weekendDelayStartTime: weekendDelayStartTime,
         quietHoursStart: quietHoursStart,
         quietHoursEnd: quietHoursEnd,
         locationLat: locationLat,
         locationLng: locationLng,
         locationCity: locationCity,
         demoModeEnabled: demoModeEnabled,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    String? userId,
    String? timezone,
    Object? wakeTime = _Undefined,
    Object? sleepTime = _Undefined,
    Object? weekendModeEnabled = _Undefined,
    Object? nightQuietEnabled = _Undefined,
    Object? weekendDelayStartTime = _Undefined,
    Object? quietHoursStart = _Undefined,
    Object? quietHoursEnd = _Undefined,
    Object? locationLat = _Undefined,
    Object? locationLng = _Undefined,
    Object? locationCity = _Undefined,
    Object? demoModeEnabled = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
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
      locationLat: locationLat is double? ? locationLat : this.locationLat,
      locationLng: locationLng is double? ? locationLng : this.locationLng,
      locationCity: locationCity is String? ? locationCity : this.locationCity,
      demoModeEnabled: demoModeEnabled is bool?
          ? demoModeEnabled
          : this.demoModeEnabled,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

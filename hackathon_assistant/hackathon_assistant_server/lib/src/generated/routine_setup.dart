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

abstract class RoutineSetup
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RoutineSetup._({
    required this.type,
    this.walkDistanceKm,
    this.windowStart,
    this.windowEnd,
  });

  factory RoutineSetup({
    required String type,
    double? walkDistanceKm,
    String? windowStart,
    String? windowEnd,
  }) = _RoutineSetupImpl;

  factory RoutineSetup.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoutineSetup(
      type: jsonSerialization['type'] as String,
      walkDistanceKm: (jsonSerialization['walkDistanceKm'] as num?)?.toDouble(),
      windowStart: jsonSerialization['windowStart'] as String?,
      windowEnd: jsonSerialization['windowEnd'] as String?,
    );
  }

  /// Routine type (WALK, HYDRATE, PILLS)
  String type;

  /// Walk distance in km (for WALK type)
  double? walkDistanceKm;

  /// Default window start time in HH:mm format
  String? windowStart;

  /// Default window end time in HH:mm format
  String? windowEnd;

  /// Returns a shallow copy of this [RoutineSetup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoutineSetup copyWith({
    String? type,
    double? walkDistanceKm,
    String? windowStart,
    String? windowEnd,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoutineSetup',
      'type': type,
      if (walkDistanceKm != null) 'walkDistanceKm': walkDistanceKm,
      if (windowStart != null) 'windowStart': windowStart,
      if (windowEnd != null) 'windowEnd': windowEnd,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoutineSetup',
      'type': type,
      if (walkDistanceKm != null) 'walkDistanceKm': walkDistanceKm,
      if (windowStart != null) 'windowStart': windowStart,
      if (windowEnd != null) 'windowEnd': windowEnd,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoutineSetupImpl extends RoutineSetup {
  _RoutineSetupImpl({
    required String type,
    double? walkDistanceKm,
    String? windowStart,
    String? windowEnd,
  }) : super._(
         type: type,
         walkDistanceKm: walkDistanceKm,
         windowStart: windowStart,
         windowEnd: windowEnd,
       );

  /// Returns a shallow copy of this [RoutineSetup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoutineSetup copyWith({
    String? type,
    Object? walkDistanceKm = _Undefined,
    Object? windowStart = _Undefined,
    Object? windowEnd = _Undefined,
  }) {
    return RoutineSetup(
      type: type ?? this.type,
      walkDistanceKm: walkDistanceKm is double?
          ? walkDistanceKm
          : this.walkDistanceKm,
      windowStart: windowStart is String? ? windowStart : this.windowStart,
      windowEnd: windowEnd is String? ? windowEnd : this.windowEnd,
    );
  }
}

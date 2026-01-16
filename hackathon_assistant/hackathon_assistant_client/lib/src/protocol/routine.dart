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

abstract class Routine implements _i1.SerializableModel {
  Routine._({
    this.id,
    required this.userId,
    required this.type,
    this.defaultWindowStart,
    this.defaultWindowEnd,
    this.params,
    this.enabled,
    this.createdAt,
    this.updatedAt,
  });

  factory Routine({
    int? id,
    required String userId,
    required String type,
    String? defaultWindowStart,
    String? defaultWindowEnd,
    String? params,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RoutineImpl;

  factory Routine.fromJson(Map<String, dynamic> jsonSerialization) {
    return Routine(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      type: jsonSerialization['type'] as String,
      defaultWindowStart: jsonSerialization['defaultWindowStart'] as String?,
      defaultWindowEnd: jsonSerialization['defaultWindowEnd'] as String?,
      params: jsonSerialization['params'] as String?,
      enabled: jsonSerialization['enabled'] as bool?,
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

  /// User ID (foreign key to user)
  String userId;

  /// Routine type enum: WALK | HYDRATE | PILLS
  String type;

  /// Default window start time in HH:mm format
  String? defaultWindowStart;

  /// Default window end time in HH:mm format
  String? defaultWindowEnd;

  /// Parameters as JSON string
  String? params;

  /// Whether routine is enabled
  bool? enabled;

  /// Timestamp when record was created
  DateTime? createdAt;

  /// Timestamp when record was last updated
  DateTime? updatedAt;

  /// Returns a shallow copy of this [Routine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Routine copyWith({
    int? id,
    String? userId,
    String? type,
    String? defaultWindowStart,
    String? defaultWindowEnd,
    String? params,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Routine',
      if (id != null) 'id': id,
      'userId': userId,
      'type': type,
      if (defaultWindowStart != null) 'defaultWindowStart': defaultWindowStart,
      if (defaultWindowEnd != null) 'defaultWindowEnd': defaultWindowEnd,
      if (params != null) 'params': params,
      if (enabled != null) 'enabled': enabled,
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

class _RoutineImpl extends Routine {
  _RoutineImpl({
    int? id,
    required String userId,
    required String type,
    String? defaultWindowStart,
    String? defaultWindowEnd,
    String? params,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         type: type,
         defaultWindowStart: defaultWindowStart,
         defaultWindowEnd: defaultWindowEnd,
         params: params,
         enabled: enabled,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Routine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Routine copyWith({
    Object? id = _Undefined,
    String? userId,
    String? type,
    Object? defaultWindowStart = _Undefined,
    Object? defaultWindowEnd = _Undefined,
    Object? params = _Undefined,
    Object? enabled = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return Routine(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      defaultWindowStart: defaultWindowStart is String?
          ? defaultWindowStart
          : this.defaultWindowStart,
      defaultWindowEnd: defaultWindowEnd is String?
          ? defaultWindowEnd
          : this.defaultWindowEnd,
      params: params is String? ? params : this.params,
      enabled: enabled is bool? ? enabled : this.enabled,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

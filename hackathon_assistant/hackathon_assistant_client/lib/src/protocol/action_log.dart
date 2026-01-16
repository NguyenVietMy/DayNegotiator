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

abstract class ActionLog implements _i1.SerializableModel {
  ActionLog._({
    this.id,
    required this.userId,
    this.suggestionId,
    required this.actionType,
    this.payload,
    this.createdAt,
  });

  factory ActionLog({
    int? id,
    required String userId,
    int? suggestionId,
    required String actionType,
    String? payload,
    DateTime? createdAt,
  }) = _ActionLogImpl;

  factory ActionLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionLog(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      suggestionId: jsonSerialization['suggestionId'] as int?,
      actionType: jsonSerialization['actionType'] as String,
      payload: jsonSerialization['payload'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// Unique identifier (auto-generated)
  int? id;

  /// User ID (foreign key to user)
  String userId;

  /// Suggestion card ID (foreign key to SuggestionCard)
  int? suggestionId;

  /// Action type enum: EARLIER | INDOOR | SKIP | DISMISS
  String actionType;

  /// Payload as JSON string
  String? payload;

  /// Timestamp when action was logged
  DateTime? createdAt;

  /// Returns a shallow copy of this [ActionLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ActionLog copyWith({
    int? id,
    String? userId,
    int? suggestionId,
    String? actionType,
    String? payload,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionLog',
      if (id != null) 'id': id,
      'userId': userId,
      if (suggestionId != null) 'suggestionId': suggestionId,
      'actionType': actionType,
      if (payload != null) 'payload': payload,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionLogImpl extends ActionLog {
  _ActionLogImpl({
    int? id,
    required String userId,
    int? suggestionId,
    required String actionType,
    String? payload,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         suggestionId: suggestionId,
         actionType: actionType,
         payload: payload,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ActionLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ActionLog copyWith({
    Object? id = _Undefined,
    String? userId,
    Object? suggestionId = _Undefined,
    String? actionType,
    Object? payload = _Undefined,
    Object? createdAt = _Undefined,
  }) {
    return ActionLog(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      suggestionId: suggestionId is int? ? suggestionId : this.suggestionId,
      actionType: actionType ?? this.actionType,
      payload: payload is String? ? payload : this.payload,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
    );
  }
}

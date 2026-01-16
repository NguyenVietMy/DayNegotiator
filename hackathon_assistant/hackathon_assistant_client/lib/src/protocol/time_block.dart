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

abstract class TimeBlock implements _i1.SerializableModel {
  TimeBlock._({
    this.id,
    required this.userId,
    required this.startAt,
    required this.endAt,
    required this.title,
    required this.source,
    this.metadata,
    this.reminderScheduled,
    this.createdAt,
    this.updatedAt,
  });

  factory TimeBlock({
    int? id,
    required String userId,
    required DateTime startAt,
    required DateTime endAt,
    required String title,
    required String source,
    String? metadata,
    bool? reminderScheduled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TimeBlockImpl;

  factory TimeBlock.fromJson(Map<String, dynamic> jsonSerialization) {
    return TimeBlock(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      startAt: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['startAt']),
      endAt: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endAt']),
      title: jsonSerialization['title'] as String,
      source: jsonSerialization['source'] as String,
      metadata: jsonSerialization['metadata'] as String?,
      reminderScheduled: jsonSerialization['reminderScheduled'] as bool?,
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

  /// Start timestamp with timezone normalization
  DateTime startAt;

  /// End timestamp
  DateTime endAt;

  /// Title/description of the time block
  String title;

  /// Source enum: ROUTINE | USER | AI
  String source;

  /// Metadata as JSON string (optional)
  String? metadata;

  /// Tracks if local notification was scheduled
  bool? reminderScheduled;

  /// Timestamp when record was created
  DateTime? createdAt;

  /// Timestamp when record was last updated
  DateTime? updatedAt;

  /// Returns a shallow copy of this [TimeBlock]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TimeBlock copyWith({
    int? id,
    String? userId,
    DateTime? startAt,
    DateTime? endAt,
    String? title,
    String? source,
    String? metadata,
    bool? reminderScheduled,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TimeBlock',
      if (id != null) 'id': id,
      'userId': userId,
      'startAt': startAt.toJson(),
      'endAt': endAt.toJson(),
      'title': title,
      'source': source,
      if (metadata != null) 'metadata': metadata,
      if (reminderScheduled != null) 'reminderScheduled': reminderScheduled,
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

class _TimeBlockImpl extends TimeBlock {
  _TimeBlockImpl({
    int? id,
    required String userId,
    required DateTime startAt,
    required DateTime endAt,
    required String title,
    required String source,
    String? metadata,
    bool? reminderScheduled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         startAt: startAt,
         endAt: endAt,
         title: title,
         source: source,
         metadata: metadata,
         reminderScheduled: reminderScheduled,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TimeBlock]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TimeBlock copyWith({
    Object? id = _Undefined,
    String? userId,
    DateTime? startAt,
    DateTime? endAt,
    String? title,
    String? source,
    Object? metadata = _Undefined,
    Object? reminderScheduled = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return TimeBlock(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      title: title ?? this.title,
      source: source ?? this.source,
      metadata: metadata is String? ? metadata : this.metadata,
      reminderScheduled: reminderScheduled is bool?
          ? reminderScheduled
          : this.reminderScheduled,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

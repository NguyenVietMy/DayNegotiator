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

abstract class SuggestionCard implements _i1.SerializableModel {
  SuggestionCard._({
    this.id,
    required this.userId,
    this.createdAt,
    required this.type,
    this.title,
    this.context,
    required this.status,
    this.dedupeKey,
    this.expiresAt,
  });

  factory SuggestionCard({
    int? id,
    required String userId,
    DateTime? createdAt,
    required String type,
    String? title,
    String? context,
    required String status,
    String? dedupeKey,
    DateTime? expiresAt,
  }) = _SuggestionCardImpl;

  factory SuggestionCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return SuggestionCard(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      type: jsonSerialization['type'] as String,
      title: jsonSerialization['title'] as String?,
      context: jsonSerialization['context'] as String?,
      status: jsonSerialization['status'] as String,
      dedupeKey: jsonSerialization['dedupeKey'] as String?,
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
    );
  }

  /// Unique identifier (auto-generated)
  int? id;

  /// User ID (foreign key to user)
  String userId;

  /// Timestamp when card was created
  DateTime? createdAt;

  /// Card type enum:
  String type;

  /// Human-readable title for the card
  String? title;

  /// Context as JSON string
  String? context;

  /// Status enum: OPEN | ACCEPTED | DISMISSED | EXPIRED
  String status;

  /// Deduplication key
  String? dedupeKey;

  /// Expiration timestamp (optional)
  DateTime? expiresAt;

  /// Returns a shallow copy of this [SuggestionCard]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SuggestionCard copyWith({
    int? id,
    String? userId,
    DateTime? createdAt,
    String? type,
    String? title,
    String? context,
    String? status,
    String? dedupeKey,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SuggestionCard',
      if (id != null) 'id': id,
      'userId': userId,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      'type': type,
      if (title != null) 'title': title,
      if (context != null) 'context': context,
      'status': status,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SuggestionCardImpl extends SuggestionCard {
  _SuggestionCardImpl({
    int? id,
    required String userId,
    DateTime? createdAt,
    required String type,
    String? title,
    String? context,
    required String status,
    String? dedupeKey,
    DateTime? expiresAt,
  }) : super._(
         id: id,
         userId: userId,
         createdAt: createdAt,
         type: type,
         title: title,
         context: context,
         status: status,
         dedupeKey: dedupeKey,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [SuggestionCard]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SuggestionCard copyWith({
    Object? id = _Undefined,
    String? userId,
    Object? createdAt = _Undefined,
    String? type,
    Object? title = _Undefined,
    Object? context = _Undefined,
    String? status,
    Object? dedupeKey = _Undefined,
    Object? expiresAt = _Undefined,
  }) {
    return SuggestionCard(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      type: type ?? this.type,
      title: title is String? ? title : this.title,
      context: context is String? ? context : this.context,
      status: status ?? this.status,
      dedupeKey: dedupeKey is String? ? dedupeKey : this.dedupeKey,
      expiresAt: expiresAt is DateTime? ? expiresAt : this.expiresAt,
    );
  }
}

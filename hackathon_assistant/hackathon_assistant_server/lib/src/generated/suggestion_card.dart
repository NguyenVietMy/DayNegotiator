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

abstract class SuggestionCard
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = SuggestionCardTable();

  static const db = SuggestionCardRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static SuggestionCardInclude include() {
    return SuggestionCardInclude._();
  }

  static SuggestionCardIncludeList includeList({
    _i1.WhereExpressionBuilder<SuggestionCardTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SuggestionCardTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SuggestionCardTable>? orderByList,
    SuggestionCardInclude? include,
  }) {
    return SuggestionCardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SuggestionCard.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SuggestionCard.t),
      include: include,
    );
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

class SuggestionCardUpdateTable extends _i1.UpdateTable<SuggestionCardTable> {
  SuggestionCardUpdateTable(super.table);

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime? value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> title(String? value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> context(String? value) => _i1.ColumnValue(
    table.context,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<String, String> dedupeKey(String? value) => _i1.ColumnValue(
    table.dedupeKey,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> expiresAt(DateTime? value) =>
      _i1.ColumnValue(
        table.expiresAt,
        value,
      );
}

class SuggestionCardTable extends _i1.Table<int?> {
  SuggestionCardTable({super.tableRelation})
    : super(tableName: 'suggestion_card') {
    updateTable = SuggestionCardUpdateTable(this);
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    context = _i1.ColumnString(
      'context',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    dedupeKey = _i1.ColumnString(
      'dedupeKey',
      this,
    );
    expiresAt = _i1.ColumnDateTime(
      'expiresAt',
      this,
    );
  }

  late final SuggestionCardUpdateTable updateTable;

  /// User ID (foreign key to user)
  late final _i1.ColumnString userId;

  /// Timestamp when card was created
  late final _i1.ColumnDateTime createdAt;

  /// Card type enum:
  late final _i1.ColumnString type;

  /// Human-readable title for the card
  late final _i1.ColumnString title;

  /// Context as JSON string
  late final _i1.ColumnString context;

  /// Status enum: OPEN | ACCEPTED | DISMISSED | EXPIRED
  late final _i1.ColumnString status;

  /// Deduplication key
  late final _i1.ColumnString dedupeKey;

  /// Expiration timestamp (optional)
  late final _i1.ColumnDateTime expiresAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    createdAt,
    type,
    title,
    context,
    status,
    dedupeKey,
    expiresAt,
  ];
}

class SuggestionCardInclude extends _i1.IncludeObject {
  SuggestionCardInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SuggestionCard.t;
}

class SuggestionCardIncludeList extends _i1.IncludeList {
  SuggestionCardIncludeList._({
    _i1.WhereExpressionBuilder<SuggestionCardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SuggestionCard.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SuggestionCard.t;
}

class SuggestionCardRepository {
  const SuggestionCardRepository._();

  /// Returns a list of [SuggestionCard]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<SuggestionCard>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SuggestionCardTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SuggestionCardTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SuggestionCardTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SuggestionCard>(
      where: where?.call(SuggestionCard.t),
      orderBy: orderBy?.call(SuggestionCard.t),
      orderByList: orderByList?.call(SuggestionCard.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SuggestionCard] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<SuggestionCard?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SuggestionCardTable>? where,
    int? offset,
    _i1.OrderByBuilder<SuggestionCardTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SuggestionCardTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SuggestionCard>(
      where: where?.call(SuggestionCard.t),
      orderBy: orderBy?.call(SuggestionCard.t),
      orderByList: orderByList?.call(SuggestionCard.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SuggestionCard] by its [id] or null if no such row exists.
  Future<SuggestionCard?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SuggestionCard>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SuggestionCard]s in the list and returns the inserted rows.
  ///
  /// The returned [SuggestionCard]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SuggestionCard>> insert(
    _i1.Session session,
    List<SuggestionCard> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SuggestionCard>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SuggestionCard] and returns the inserted row.
  ///
  /// The returned [SuggestionCard] will have its `id` field set.
  Future<SuggestionCard> insertRow(
    _i1.Session session,
    SuggestionCard row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SuggestionCard>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SuggestionCard]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SuggestionCard>> update(
    _i1.Session session,
    List<SuggestionCard> rows, {
    _i1.ColumnSelections<SuggestionCardTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SuggestionCard>(
      rows,
      columns: columns?.call(SuggestionCard.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SuggestionCard]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SuggestionCard> updateRow(
    _i1.Session session,
    SuggestionCard row, {
    _i1.ColumnSelections<SuggestionCardTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SuggestionCard>(
      row,
      columns: columns?.call(SuggestionCard.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SuggestionCard] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SuggestionCard?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<SuggestionCardUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<SuggestionCard>(
      id,
      columnValues: columnValues(SuggestionCard.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SuggestionCard]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<SuggestionCard>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<SuggestionCardUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SuggestionCardTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SuggestionCardTable>? orderBy,
    _i1.OrderByListBuilder<SuggestionCardTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<SuggestionCard>(
      columnValues: columnValues(SuggestionCard.t.updateTable),
      where: where(SuggestionCard.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SuggestionCard.t),
      orderByList: orderByList?.call(SuggestionCard.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [SuggestionCard]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SuggestionCard>> delete(
    _i1.Session session,
    List<SuggestionCard> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SuggestionCard>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SuggestionCard].
  Future<SuggestionCard> deleteRow(
    _i1.Session session,
    SuggestionCard row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SuggestionCard>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SuggestionCard>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SuggestionCardTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SuggestionCard>(
      where: where(SuggestionCard.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SuggestionCardTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SuggestionCard>(
      where: where?.call(SuggestionCard.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

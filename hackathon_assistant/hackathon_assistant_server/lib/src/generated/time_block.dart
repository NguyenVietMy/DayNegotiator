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

abstract class TimeBlock
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = TimeBlockTable();

  static const db = TimeBlockRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static TimeBlockInclude include() {
    return TimeBlockInclude._();
  }

  static TimeBlockIncludeList includeList({
    _i1.WhereExpressionBuilder<TimeBlockTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TimeBlockTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TimeBlockTable>? orderByList,
    TimeBlockInclude? include,
  }) {
    return TimeBlockIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TimeBlock.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TimeBlock.t),
      include: include,
    );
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

class TimeBlockUpdateTable extends _i1.UpdateTable<TimeBlockTable> {
  TimeBlockUpdateTable(super.table);

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> startAt(DateTime value) =>
      _i1.ColumnValue(
        table.startAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> endAt(DateTime value) => _i1.ColumnValue(
    table.endAt,
    value,
  );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> source(String value) => _i1.ColumnValue(
    table.source,
    value,
  );

  _i1.ColumnValue<String, String> metadata(String? value) => _i1.ColumnValue(
    table.metadata,
    value,
  );

  _i1.ColumnValue<bool, bool> reminderScheduled(bool? value) => _i1.ColumnValue(
    table.reminderScheduled,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime? value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class TimeBlockTable extends _i1.Table<int?> {
  TimeBlockTable({super.tableRelation}) : super(tableName: 'time_block') {
    updateTable = TimeBlockUpdateTable(this);
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    startAt = _i1.ColumnDateTime(
      'startAt',
      this,
    );
    endAt = _i1.ColumnDateTime(
      'endAt',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    source = _i1.ColumnString(
      'source',
      this,
    );
    metadata = _i1.ColumnString(
      'metadata',
      this,
    );
    reminderScheduled = _i1.ColumnBool(
      'reminderScheduled',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final TimeBlockUpdateTable updateTable;

  /// User ID (foreign key to user)
  late final _i1.ColumnString userId;

  /// Start timestamp with timezone normalization
  late final _i1.ColumnDateTime startAt;

  /// End timestamp
  late final _i1.ColumnDateTime endAt;

  /// Title/description of the time block
  late final _i1.ColumnString title;

  /// Source enum: ROUTINE | USER | AI
  late final _i1.ColumnString source;

  /// Metadata as JSON string (optional)
  late final _i1.ColumnString metadata;

  /// Tracks if local notification was scheduled
  late final _i1.ColumnBool reminderScheduled;

  /// Timestamp when record was created
  late final _i1.ColumnDateTime createdAt;

  /// Timestamp when record was last updated
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    startAt,
    endAt,
    title,
    source,
    metadata,
    reminderScheduled,
    createdAt,
    updatedAt,
  ];
}

class TimeBlockInclude extends _i1.IncludeObject {
  TimeBlockInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TimeBlock.t;
}

class TimeBlockIncludeList extends _i1.IncludeList {
  TimeBlockIncludeList._({
    _i1.WhereExpressionBuilder<TimeBlockTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TimeBlock.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TimeBlock.t;
}

class TimeBlockRepository {
  const TimeBlockRepository._();

  /// Returns a list of [TimeBlock]s matching the given query parameters.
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
  Future<List<TimeBlock>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TimeBlockTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TimeBlockTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TimeBlockTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<TimeBlock>(
      where: where?.call(TimeBlock.t),
      orderBy: orderBy?.call(TimeBlock.t),
      orderByList: orderByList?.call(TimeBlock.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [TimeBlock] matching the given query parameters.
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
  Future<TimeBlock?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TimeBlockTable>? where,
    int? offset,
    _i1.OrderByBuilder<TimeBlockTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TimeBlockTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<TimeBlock>(
      where: where?.call(TimeBlock.t),
      orderBy: orderBy?.call(TimeBlock.t),
      orderByList: orderByList?.call(TimeBlock.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [TimeBlock] by its [id] or null if no such row exists.
  Future<TimeBlock?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<TimeBlock>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [TimeBlock]s in the list and returns the inserted rows.
  ///
  /// The returned [TimeBlock]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<TimeBlock>> insert(
    _i1.Session session,
    List<TimeBlock> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<TimeBlock>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [TimeBlock] and returns the inserted row.
  ///
  /// The returned [TimeBlock] will have its `id` field set.
  Future<TimeBlock> insertRow(
    _i1.Session session,
    TimeBlock row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TimeBlock>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TimeBlock]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TimeBlock>> update(
    _i1.Session session,
    List<TimeBlock> rows, {
    _i1.ColumnSelections<TimeBlockTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TimeBlock>(
      rows,
      columns: columns?.call(TimeBlock.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TimeBlock]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TimeBlock> updateRow(
    _i1.Session session,
    TimeBlock row, {
    _i1.ColumnSelections<TimeBlockTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TimeBlock>(
      row,
      columns: columns?.call(TimeBlock.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TimeBlock] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TimeBlock?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<TimeBlockUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TimeBlock>(
      id,
      columnValues: columnValues(TimeBlock.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TimeBlock]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TimeBlock>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<TimeBlockUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TimeBlockTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TimeBlockTable>? orderBy,
    _i1.OrderByListBuilder<TimeBlockTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TimeBlock>(
      columnValues: columnValues(TimeBlock.t.updateTable),
      where: where(TimeBlock.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TimeBlock.t),
      orderByList: orderByList?.call(TimeBlock.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TimeBlock]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TimeBlock>> delete(
    _i1.Session session,
    List<TimeBlock> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TimeBlock>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TimeBlock].
  Future<TimeBlock> deleteRow(
    _i1.Session session,
    TimeBlock row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TimeBlock>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TimeBlock>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<TimeBlockTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TimeBlock>(
      where: where(TimeBlock.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<TimeBlockTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TimeBlock>(
      where: where?.call(TimeBlock.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

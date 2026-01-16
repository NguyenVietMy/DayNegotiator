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

abstract class ActionLog
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = ActionLogTable();

  static const db = ActionLogRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static ActionLogInclude include() {
    return ActionLogInclude._();
  }

  static ActionLogIncludeList includeList({
    _i1.WhereExpressionBuilder<ActionLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ActionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ActionLogTable>? orderByList,
    ActionLogInclude? include,
  }) {
    return ActionLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ActionLog.t),
      include: include,
    );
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

class ActionLogUpdateTable extends _i1.UpdateTable<ActionLogTable> {
  ActionLogUpdateTable(super.table);

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<int, int> suggestionId(int? value) => _i1.ColumnValue(
    table.suggestionId,
    value,
  );

  _i1.ColumnValue<String, String> actionType(String value) => _i1.ColumnValue(
    table.actionType,
    value,
  );

  _i1.ColumnValue<String, String> payload(String? value) => _i1.ColumnValue(
    table.payload,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime? value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class ActionLogTable extends _i1.Table<int?> {
  ActionLogTable({super.tableRelation}) : super(tableName: 'action_log') {
    updateTable = ActionLogUpdateTable(this);
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    suggestionId = _i1.ColumnInt(
      'suggestionId',
      this,
    );
    actionType = _i1.ColumnString(
      'actionType',
      this,
    );
    payload = _i1.ColumnString(
      'payload',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ActionLogUpdateTable updateTable;

  /// User ID (foreign key to user)
  late final _i1.ColumnString userId;

  /// Suggestion card ID (foreign key to SuggestionCard)
  late final _i1.ColumnInt suggestionId;

  /// Action type enum: EARLIER | INDOOR | SKIP | DISMISS
  late final _i1.ColumnString actionType;

  /// Payload as JSON string
  late final _i1.ColumnString payload;

  /// Timestamp when action was logged
  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    suggestionId,
    actionType,
    payload,
    createdAt,
  ];
}

class ActionLogInclude extends _i1.IncludeObject {
  ActionLogInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ActionLog.t;
}

class ActionLogIncludeList extends _i1.IncludeList {
  ActionLogIncludeList._({
    _i1.WhereExpressionBuilder<ActionLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActionLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ActionLog.t;
}

class ActionLogRepository {
  const ActionLogRepository._();

  /// Returns a list of [ActionLog]s matching the given query parameters.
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
  Future<List<ActionLog>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ActionLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ActionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ActionLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ActionLog>(
      where: where?.call(ActionLog.t),
      orderBy: orderBy?.call(ActionLog.t),
      orderByList: orderByList?.call(ActionLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ActionLog] matching the given query parameters.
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
  Future<ActionLog?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ActionLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<ActionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ActionLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ActionLog>(
      where: where?.call(ActionLog.t),
      orderBy: orderBy?.call(ActionLog.t),
      orderByList: orderByList?.call(ActionLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ActionLog] by its [id] or null if no such row exists.
  Future<ActionLog?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ActionLog>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ActionLog]s in the list and returns the inserted rows.
  ///
  /// The returned [ActionLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ActionLog>> insert(
    _i1.Session session,
    List<ActionLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ActionLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ActionLog] and returns the inserted row.
  ///
  /// The returned [ActionLog] will have its `id` field set.
  Future<ActionLog> insertRow(
    _i1.Session session,
    ActionLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ActionLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ActionLog>> update(
    _i1.Session session,
    List<ActionLog> rows, {
    _i1.ColumnSelections<ActionLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ActionLog>(
      rows,
      columns: columns?.call(ActionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActionLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActionLog> updateRow(
    _i1.Session session,
    ActionLog row, {
    _i1.ColumnSelections<ActionLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActionLog>(
      row,
      columns: columns?.call(ActionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActionLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActionLog?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ActionLogUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ActionLog>(
      id,
      columnValues: columnValues(ActionLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActionLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ActionLog>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ActionLogUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ActionLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ActionLogTable>? orderBy,
    _i1.OrderByListBuilder<ActionLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ActionLog>(
      columnValues: columnValues(ActionLog.t.updateTable),
      where: where(ActionLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionLog.t),
      orderByList: orderByList?.call(ActionLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ActionLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ActionLog>> delete(
    _i1.Session session,
    List<ActionLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ActionLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ActionLog].
  Future<ActionLog> deleteRow(
    _i1.Session session,
    ActionLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ActionLog>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ActionLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ActionLog>(
      where: where(ActionLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ActionLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ActionLog>(
      where: where?.call(ActionLog.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

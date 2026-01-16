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

abstract class Routine
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = RoutineTable();

  static const db = RoutineRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static RoutineInclude include() {
    return RoutineInclude._();
  }

  static RoutineIncludeList includeList({
    _i1.WhereExpressionBuilder<RoutineTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoutineTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoutineTable>? orderByList,
    RoutineInclude? include,
  }) {
    return RoutineIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Routine.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Routine.t),
      include: include,
    );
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

class RoutineUpdateTable extends _i1.UpdateTable<RoutineTable> {
  RoutineUpdateTable(super.table);

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> defaultWindowStart(String? value) =>
      _i1.ColumnValue(
        table.defaultWindowStart,
        value,
      );

  _i1.ColumnValue<String, String> defaultWindowEnd(String? value) =>
      _i1.ColumnValue(
        table.defaultWindowEnd,
        value,
      );

  _i1.ColumnValue<String, String> params(String? value) => _i1.ColumnValue(
    table.params,
    value,
  );

  _i1.ColumnValue<bool, bool> enabled(bool? value) => _i1.ColumnValue(
    table.enabled,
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

class RoutineTable extends _i1.Table<int?> {
  RoutineTable({super.tableRelation}) : super(tableName: 'routine') {
    updateTable = RoutineUpdateTable(this);
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    defaultWindowStart = _i1.ColumnString(
      'defaultWindowStart',
      this,
    );
    defaultWindowEnd = _i1.ColumnString(
      'defaultWindowEnd',
      this,
    );
    params = _i1.ColumnString(
      'params',
      this,
    );
    enabled = _i1.ColumnBool(
      'enabled',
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

  late final RoutineUpdateTable updateTable;

  /// User ID (foreign key to user)
  late final _i1.ColumnString userId;

  /// Routine type enum: WALK | HYDRATE | PILLS
  late final _i1.ColumnString type;

  /// Default window start time in HH:mm format
  late final _i1.ColumnString defaultWindowStart;

  /// Default window end time in HH:mm format
  late final _i1.ColumnString defaultWindowEnd;

  /// Parameters as JSON string
  late final _i1.ColumnString params;

  /// Whether routine is enabled
  late final _i1.ColumnBool enabled;

  /// Timestamp when record was created
  late final _i1.ColumnDateTime createdAt;

  /// Timestamp when record was last updated
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    type,
    defaultWindowStart,
    defaultWindowEnd,
    params,
    enabled,
    createdAt,
    updatedAt,
  ];
}

class RoutineInclude extends _i1.IncludeObject {
  RoutineInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Routine.t;
}

class RoutineIncludeList extends _i1.IncludeList {
  RoutineIncludeList._({
    _i1.WhereExpressionBuilder<RoutineTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Routine.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Routine.t;
}

class RoutineRepository {
  const RoutineRepository._();

  /// Returns a list of [Routine]s matching the given query parameters.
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
  Future<List<Routine>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RoutineTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoutineTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoutineTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Routine>(
      where: where?.call(Routine.t),
      orderBy: orderBy?.call(Routine.t),
      orderByList: orderByList?.call(Routine.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Routine] matching the given query parameters.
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
  Future<Routine?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RoutineTable>? where,
    int? offset,
    _i1.OrderByBuilder<RoutineTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoutineTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Routine>(
      where: where?.call(Routine.t),
      orderBy: orderBy?.call(Routine.t),
      orderByList: orderByList?.call(Routine.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Routine] by its [id] or null if no such row exists.
  Future<Routine?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Routine>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Routine]s in the list and returns the inserted rows.
  ///
  /// The returned [Routine]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Routine>> insert(
    _i1.Session session,
    List<Routine> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Routine>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Routine] and returns the inserted row.
  ///
  /// The returned [Routine] will have its `id` field set.
  Future<Routine> insertRow(
    _i1.Session session,
    Routine row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Routine>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Routine]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Routine>> update(
    _i1.Session session,
    List<Routine> rows, {
    _i1.ColumnSelections<RoutineTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Routine>(
      rows,
      columns: columns?.call(Routine.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Routine]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Routine> updateRow(
    _i1.Session session,
    Routine row, {
    _i1.ColumnSelections<RoutineTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Routine>(
      row,
      columns: columns?.call(Routine.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Routine] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Routine?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RoutineUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Routine>(
      id,
      columnValues: columnValues(Routine.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Routine]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Routine>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RoutineUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RoutineTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoutineTable>? orderBy,
    _i1.OrderByListBuilder<RoutineTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Routine>(
      columnValues: columnValues(Routine.t.updateTable),
      where: where(Routine.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Routine.t),
      orderByList: orderByList?.call(Routine.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Routine]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Routine>> delete(
    _i1.Session session,
    List<Routine> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Routine>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Routine].
  Future<Routine> deleteRow(
    _i1.Session session,
    Routine row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Routine>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Routine>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RoutineTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Routine>(
      where: where(Routine.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RoutineTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Routine>(
      where: where?.call(Routine.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

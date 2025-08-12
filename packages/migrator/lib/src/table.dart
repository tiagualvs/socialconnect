import 'column.dart';
import 'column_type.dart';
import 'constraints.dart';
import 'default.dart';

class Table {
  bool _toDrop = false;
  final List<Column> _columns = [];
  final List<Constraint> _constraints = [];
  final String name;

  Table(this.name);

  /// Create a new column
  Table column(
    String name,
    ColumnType type, {
    bool primaryKey = false,
    bool unique = false,
    bool nullable = false,
    Default? defaultValue,
  }) {
    if (_columns.any((e) => e.name == name)) {
      throw Exception('Column $name already exists!');
    }
    if (_columns.any((e) => e.primaryKey && primaryKey)) {
      throw Exception('Table ${this.name} already has a primary key!');
    }
    final column = Column(
      name,
      type,
      primaryKey: primaryKey,
      unique: unique,
      nullable: nullable,
      defaultValue: defaultValue,
    );
    _columns.add(column);
    return this;
  }

  /// Create a new constraint
  Table constraint(Constraint constraint) {
    _constraints.add(constraint);
    return this;
  }

  /// Drop the table
  void drop() => _toDrop = true;

  Table clone({bool? toDrop, List<Column>? columns, List<Constraint>? constraints}) {
    return Table(name)
      .._toDrop = toDrop ?? _toDrop
      .._columns.addAll(columns ?? [])
      .._constraints.addAll(constraints ?? []);
  }

  @override
  String toString() {
    if (_toDrop) return 'DROP TABLE IF EXISTS $name;';
    return '''CREATE TABLE IF NOT EXISTS $name (
${[..._columns.map((e) => '  ${e.toString()}'), ..._constraints.map((e) => '  ${e.toString()}')].join(',\n')}
);''';
  }
}

abstract class Migration {
  final int version;

  const Migration(this.version);

  void up(Builder builder);
  void down(Builder builder);
}

class Builder {
  final List<Builder> _builders = [];

  Builder();

  /// Create a new table
  Table table(String name) {
    final table = Table(name);
    _builders.add(table);
    return table;
  }

  AlterTable alterTable(String name) {
    final table = AlterTable(name);
    _builders.add(table);
    return table;
  }

  /// Run a raw sql statement
  Raw raw(String sql) {
    final sqlBuilder = Raw(sql);
    _builders.add(sqlBuilder);
    return sqlBuilder;
  }

  /// Reset the builder
  void reset() => _builders.clear();

  @override
  String toString() => _builders.map((e) => e.toString()).join('\n\n');
}

class Raw extends Builder {
  final String rawStr;

  Raw(this.rawStr);

  @override
  String toString() => rawStr;
}

class Table extends Builder {
  bool _toDrop = false;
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
    if (_builders.any((e) => e is Column && e.name == name)) {
      throw Exception('Column $name already exists!');
    }
    if (_builders.any((e) => e is Column && e.primaryKey == primaryKey)) {
      throw Exception('Column $name already has a primary key!');
    }
    final column = Column(
      name,
      type,
      primaryKey: primaryKey,
      unique: unique,
      nullable: nullable,
      defaultValue: defaultValue,
    );
    _builders.add(column);
    return this;
  }

  /// Create a new constraint
  Table constraint(Constraint constraint) {
    _constraints.add(constraint);
    return this;
  }

  /// Drop the table
  void drop() => _toDrop = true;

  Table clone({
    bool? toDrop,
    List<Builder>? builders,
    List<Constraint>? constraints,
  }) {
    return Table(name)
      .._toDrop = toDrop ?? _toDrop
      .._builders.addAll(builders ?? [])
      .._constraints.addAll(constraints ?? []);
  }

  @override
  String toString() {
    if (_toDrop) return 'DROP TABLE IF EXISTS $name;';
    return '''CREATE TABLE IF NOT EXISTS $name (
${[..._builders.map((e) => '  ${e.toString()}'), ..._constraints.map((e) => '  ${e.toString()}')].join(',\n')}
);''';
  }
}

class AlterTable extends Builder {
  String _content = '';
  final String name;
  AlterTable(this.name);

  void addColumn(
    String name,
    ColumnType type, {
    bool nullable = false,
    Default? defaultValue,
  }) {
    if (_content.isNotEmpty) throw Exception('Cannot add column after other operations!');
    _content =
        'ALTER TABLE ${this.name} ADD COLUMN $name $type${nullable ? '' : ' NOT NULL'}${defaultValue != null ? ' DEFAULT $defaultValue' : ''};';
  }

  void dropColumn(String name) {
    if (_content.isNotEmpty) throw Exception('Cannot drop column after other operations!');
    _content = 'ALTER TABLE ${this.name} DROP COLUMN $name;';
  }

  void alterColumnName(String oldName, String newName) {
    if (_content.isNotEmpty) throw Exception('Cannot rename column after other operations!');
    _content = 'ALTER TABLE $name RENAME COLUMN $oldName TO $newName;';
  }

  void alterColumnType(String name, ColumnType type) {
    if (_content.isNotEmpty) throw Exception('Cannot rename column after other operations!');
    _content = 'ALTER TABLE ${this.name} ALTER COLUMN $name TYPE $type;';
  }

  void alterColumnSetDefault(String name, Default defaultValue) {
    if (_content.isNotEmpty) throw Exception('Cannot rename column after other operations!');
    _content = 'ALTER TABLE ${this.name} ALTER COLUMN $name SET DEFAULT $defaultValue;';
  }

  void alterColumnDropDefault(String name) {
    if (_content.isNotEmpty) throw Exception('Cannot rename column after other operations!');
    _content = 'ALTER TABLE ${this.name} ALTER COLUMN $name DROP DEFAULT;';
  }

  void alterColumnSetNotNull(String name) {
    if (_content.isNotEmpty) throw Exception('Cannot rename column after other operations!');
    _content = 'ALTER TABLE ${this.name} ALTER COLUMN $name SET NOT NULL;';
  }

  void alterColumnDropNotNull(String name) {
    if (_content.isNotEmpty) throw Exception('Cannot rename column after other operations!');
    _content = 'ALTER TABLE ${this.name} ALTER COLUMN $name DROP NOT NULL;';
  }

  @override
  Table table(String name) {
    throw UnimplementedError('Cannot create a table inside an alter table operation!');
  }

  @override
  AlterTable alterTable(String name) {
    throw UnimplementedError('Cannot create an alter table inside an alter table operation!');
  }

  @override
  String toString() => _content;
}

class Column extends Builder {
  final String name;
  final ColumnType type;
  final bool primaryKey;
  final bool unique;
  final bool nullable;
  final Default? defaultValue;

  Column(
    this.name,
    this.type, {
    this.primaryKey = false,
    this.unique = false,
    this.nullable = false,
    this.defaultValue,
  });

  @override
  String toString() {
    final parts = [
      if (primaryKey) 'PRIMARY KEY',
      if (unique && !primaryKey) 'UNIQUE',
      if (!nullable && !primaryKey) 'NOT NULL',
      if (defaultValue != null) 'DEFAULT $defaultValue',
    ];
    return '$name $type ${parts.join(' ')}'.trim();
  }
}

sealed class Constraint {
  const Constraint();
}

final class PrimaryKey extends Constraint {
  final List<String> columns;
  const PrimaryKey(this.columns);
  @override
  String toString() => 'PRIMARY KEY(${columns.join(', ')})';
}

final class Unique extends Constraint {
  final List<String> columns;
  const Unique(this.columns);
  @override
  String toString() => 'UNIQUE(${columns.join(', ')})';
}

final class ForeignKey extends Constraint {
  final String fromColumn;
  final String toTable;
  final String toColumn;
  final Action onDelete;
  final Action onUpdate;
  const ForeignKey(
    this.fromColumn,
    this.toTable,
    this.toColumn, {
    this.onDelete = const Cascade(),
    this.onUpdate = const Cascade(),
  });

  @override
  String toString() =>
      'CONSTRAINT fk_$fromColumn FOREIGN KEY($fromColumn) REFERENCES $toTable($toColumn) ON DELETE ${onDelete.toString()} ON UPDATE ${onUpdate.toString()}';
}

sealed class Action {
  const Action();
}

final class Cascade extends Action {
  const Cascade();
  @override
  String toString() => 'CASCADE';
}

final class NoAction extends Action {
  const NoAction();
  @override
  String toString() => 'NO ACTION';
}

final class SetNull extends Action {
  const SetNull();
  @override
  String toString() => 'SET NULL';
}

final class SetDefault extends Action {
  const SetDefault();
  @override
  String toString() => 'SET DEFAULT';
}

final class Restrict extends Action {
  const Restrict();
  @override
  String toString() => 'RESTRICT';
}

sealed class Default {
  const Default();
}

final class DefaultNow extends Default {
  const DefaultNow();
  @override
  String toString() => 'NOW()';
}

final class DefaultUuid extends Default {
  final String command;
  const DefaultUuid() : command = 'gen_random_uuid()';
  const DefaultUuid.v4() : command = 'uuid_generate_v4()';
  const DefaultUuid.custom(this.command);

  @override
  String toString() => command;
}

final class DefaultFunction extends Default {
  final String command;
  const DefaultFunction(this.command);
  @override
  String toString() => command;
}

final class DefaultValue extends Default {
  final Object value;
  const DefaultValue(this.value);
  @override
  String toString() => switch (value.runtimeType) {
    const (String) => "'$value'",
    _ => value.toString(),
  };
}

sealed class ColumnType {
  const ColumnType();
}

final class Varchar extends ColumnType {
  final int length;
  const Varchar([this.length = 255]);
  @override
  String toString() => 'VARCHAR($length)';
}

final class Text extends ColumnType {
  const Text();
  @override
  String toString() => 'TEXT';
}

final class Uuid extends ColumnType {
  const Uuid();
  @override
  String toString() => 'UUID';
}

final class Integer extends ColumnType {
  const Integer();
  @override
  String toString() => 'INTEGER';
}

final class Boolean extends ColumnType {
  const Boolean();
  @override
  String toString() => 'BOOLEAN';
}

final class Timestamp extends ColumnType {
  const Timestamp();
  @override
  String toString() => 'TIMESTAMP';
}

final class Json extends ColumnType {
  const Json();
  @override
  String toString() => 'JSON';
}

final class Jsonb extends ColumnType {
  const Jsonb();
  @override
  String toString() => 'JSONB';
}

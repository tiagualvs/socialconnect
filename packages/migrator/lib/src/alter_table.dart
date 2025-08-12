import 'column_type.dart';
import 'constraints.dart';
import 'default.dart';

class AlterTable {
  String _content = '';
  final String name;
  AlterTable(this.name);

  void addColumn(String name, ColumnType type, {bool nullable = false, Default? defaultValue}) {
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

  void addConstraint(Constraint constraint) {
    if (_content.isNotEmpty) throw Exception('Cannot add constraint after other operations!');
    _content = 'ALTER TABLE $name ADD ${constraint.toString()};';
  }

  void dropConstraint(String constraintName) {
    if (_content.isNotEmpty) throw Exception('Cannot drop constraint after other operations!');
    _content = 'ALTER TABLE $name DROP CONSTRAINT $constraintName;';
  }

  @override
  String toString() => _content;
}

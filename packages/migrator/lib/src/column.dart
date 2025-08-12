import 'column_type.dart';
import 'default.dart';

class Column {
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

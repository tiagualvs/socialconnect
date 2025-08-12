import 'alter_table.dart';
import 'table.dart';

class Builder {
  final List<Object> _content = [];

  Builder();

  /// Create a new table
  Table table(String name) {
    final table = Table(name);
    _content.add(table);
    return table;
  }

  /// Create a new alter table operation
  AlterTable alterTable(String name) {
    final table = AlterTable(name);
    _content.add(table);
    return table;
  }

  /// Run a raw sql statement
  void raw(String sql) => _content.add(sql);

  /// Reset the builder
  void reset() => _content.clear();

  @override
  String toString() => _content.join('\n\n');
}

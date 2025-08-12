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

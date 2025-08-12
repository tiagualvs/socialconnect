import 'actions.dart';

sealed class Constraint {
  const Constraint();
}

final class PrimaryKey extends Constraint {
  final List<String> columns;
  const PrimaryKey(this.columns);
  @override
  String toString() => 'CONSTRAINT pk_${columns.join('_')} PRIMARY KEY (${columns.join(', ')})';
}

final class Unique extends Constraint {
  final List<String> columns;
  const Unique(this.columns);
  @override
  String toString() => 'CONSTRAINT uk_${columns.join('_')} UNIQUE (${columns.join(', ')})';
}

final class Check extends Constraint {
  final String expression;
  const Check(this.expression);
  @override
  String toString() => 'CONSTRAINT ck_${expression.hashCode} CHECK ($expression)';
}

final class ForeignKey extends Constraint {
  final List<String> fromColumn;
  final String toTable;
  final List<String> toColumn;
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
      'CONSTRAINT fk_${fromColumn.join('_')} FOREIGN KEY(${fromColumn.join(', ')}) REFERENCES $toTable(${toColumn.join(', ')}) ON DELETE ${onDelete.toString()} ON UPDATE ${onUpdate.toString()}';
}

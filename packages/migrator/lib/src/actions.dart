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

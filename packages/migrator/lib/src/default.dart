sealed class Default {
  const Default();
}

final class DefaultNow extends Default {
  const DefaultNow();
  @override
  String toString() => 'NOW()';
}

final class DefaultTrue extends Default {
  const DefaultTrue();
  @override
  String toString() => 'TRUE';
}

final class DefaultFalse extends Default {
  const DefaultFalse();
  @override
  String toString() => 'FALSE';
}

final class DefaultNull extends Default {
  const DefaultNull();
  @override
  String toString() => 'NULL';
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

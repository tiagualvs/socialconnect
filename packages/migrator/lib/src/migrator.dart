import 'dart:async';
import 'dart:developer';

import 'builder.dart';
import 'migration.dart';

class Migrator {
  final int? targetVersion;
  final List<Migration> migrations;
  final bool verbose;

  const Migrator({this.targetVersion, this.migrations = const [], this.verbose = false});

  Future<void> execute({
    required FutureOr<int> Function() currentVersion,
    required Future<void> Function(String sql, int version) up,
    required Future<void> Function(String sql, int version) down,
  }) async {
    final current = await currentVersion();
    final target = targetVersion;
    final builder = Builder();
    if (target == null || target > current) {
      final toUp = migrations.where((m) => m.version > current).toList();
      for (final migration in toUp) {
        print('Migrating to version ${migration.version}...');
        migration.up(builder);
        if (verbose) log(builder.toString(), name: 'Version ${migration.version}');
        await up(builder.toString(), migration.version);
        builder.reset();
      }
    } else if (target < current) {
      final toDown = migrations.where((m) => m.version <= current && m.version > target).toList()
        ..sort((a, b) => b.version.compareTo(a.version));
      for (final migration in toDown) {
        print('Rolling back from version ${migration.version}...');
        migration.down(builder);
        if (verbose) log(builder.toString(), name: 'Version ${migration.version}');
        await down(builder.toString(), migration.version);
        builder.reset();
      }
    }
  }
}

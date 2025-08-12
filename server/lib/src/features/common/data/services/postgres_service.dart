import 'package:migrator/migrator.dart';
import 'package:migrator_postgres/migrator_postgres.dart';
import 'package:postgres/postgres.dart';

class PostgresService {
  final Connection conn;

  const PostgresService._(this.conn);

  static Future<PostgresService> open(
    String url, {
    int? targetVersion,
    List<Migration> migrations = const [],
  }) async {
    final uri = Uri.parse(url);

    final host = uri.host;
    final port = uri.port;
    final username = uri.userInfo.split(':')[0];
    final password = uri.userInfo.split(':')[1];
    final database = uri.path.split('/').last;
    final sslMode = switch (uri.queryParameters['sslmode']) {
      'disable' => SslMode.disable,
      'require' => SslMode.require,
      'verify-full' => SslMode.verifyFull,
      _ => SslMode.disable,
    };

    final conn = await Connection.open(
      Endpoint(
        host: host,
        database: database,
        port: port,
        username: username,
        password: password,
      ),
      settings: ConnectionSettings(sslMode: sslMode),
    );

    final pg = await MigratorPostgres.fromConnection(conn);

    final migrator = Migrator(targetVersion: targetVersion, migrations: migrations);

    await migrator.execute(currentVersion: pg.currentVersion, up: pg.up, down: pg.down);

    return PostgresService._(conn);
  }
}

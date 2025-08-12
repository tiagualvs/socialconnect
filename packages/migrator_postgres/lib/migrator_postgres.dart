library;

import 'package:postgres/postgres.dart';

class MigratorPostgres {
  final Connection _conn;

  const MigratorPostgres._(this._conn);

  static Future<MigratorPostgres> fromConnection(Connection conn) async {
    await conn.execute('''CREATE TABLE IF NOT EXISTS _migrations (
  version INT PRIMARY KEY,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP      
)''');
    return MigratorPostgres._(conn);
  }

  static Future<MigratorPostgres> create(String url) async {
    final uri = Uri.parse(url);
    final host = uri.host;
    final port = uri.port;
    final user = uri.userInfo.split(':')[0];
    final pass = uri.userInfo.split(':')[1];
    final database = uri.path.split('/').last;
    final sslMode = switch (uri.queryParameters['sslmode']) {
      'disable' => SslMode.disable,
      'require' => SslMode.require,
      'verify-full' => SslMode.verifyFull,
      _ => SslMode.disable,
    };
    final conn = await Connection.open(
      Endpoint(host: host, database: database, port: port, username: user, password: pass),
      settings: ConnectionSettings(sslMode: sslMode),
    );
    await conn.execute('''CREATE TABLE IF NOT EXISTS _migrations (
  version INT PRIMARY KEY,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP      
)''');
    return MigratorPostgres._(conn);
  }

  Future<int> currentVersion() async {
    final result = await _conn.execute('SELECT MAX(version) FROM _migrations;');
    if (result.isEmpty) return 0;
    return (result[0][0] as int?) ?? 0;
  }

  Future<void> up(String sql, int version) async {
    return await _conn.runTx((tx) async {
      try {
        await tx.execute(sql, queryMode: QueryMode.simple);
        await tx.execute(
          Sql.indexed('INSERT INTO _migrations (version) VALUES (?);', substitution: '?'),
          parameters: [version],
        );
      } on Exception {
        await tx.rollback();
        rethrow;
      }
    });
  }

  Future<void> down(String sql, int version) async {
    return await _conn.runTx((tx) async {
      try {
        await tx.execute(sql, queryMode: QueryMode.simple);
        await tx.execute(
          Sql.indexed('DELETE FROM _migrations WHERE version = ?;', substitution: '?'),
          parameters: [version],
        );
      } on Exception {
        await tx.rollback();
        rethrow;
      }
    });
  }
}

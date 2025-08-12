import 'package:dotenv/dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:server/src/features/common/data/migrations/email_lowercase_migration.dart';
import 'package:server/src/features/common/data/migrations/posts_migration.dart';
import 'package:server/src/features/common/data/migrations/revoked_tokens_migration.dart';
import 'package:server/src/features/common/data/migrations/starter_migration.dart';
import 'package:server/src/features/common/data/repositories/revoked_tokens_repository.dart';
import 'package:server/src/features/common/data/repositories/revoked_tokens_repository_imp.dart';
import 'package:server/src/features/common/data/repositories/users_repository.dart';
import 'package:server/src/features/common/data/repositories/users_repository_imp.dart';
import 'package:server/src/features/common/data/services/jwt_service.dart';
import 'package:server/src/features/common/data/services/postgres_service.dart';

class Server {
  const Server._();

  static Future<void> config() async {
    final env = DotEnv(includePlatformEnvironment: true, quiet: true)..load();

    final getIt = GetIt.instance;

    final databaseURL = env['DATABASE_URL'] ?? '';

    final databaseVersion = int.tryParse(env['DATABASE_VERSION'] ?? '') ?? 1;

    final postgres = await PostgresService.open(
      databaseURL,
      targetVersion: databaseVersion,
      migrations: [
        StarterMigration(),
        PostsMigration(),
        RevokedTokensMigration(),
        EmailLowercaseMigration(),
      ],
    );

    getIt.registerFactory<JwtService>(() => JwtService(env['JWT_PRIVATE_KEY'] ?? '', env['JWT_PUBLIC_KEY'] ?? ''));

    getIt.registerSingleton<PostgresService>(postgres);

    getIt.registerFactory<UsersRepository>(() => UsersRepositoryImp(postgres));

    getIt.registerFactory<RevokedTokensRepository>(() => RevokedTokensRepositoryImp(postgres));
  }
}

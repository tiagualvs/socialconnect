import 'package:postgres/postgres.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:server/src/core/result.dart';
import 'package:server/src/features/common/data/services/postgres_service.dart';
import 'package:server/src/features/common/domain/entities/revoked_token_entity.dart';

import 'revoked_tokens_repository.dart';

class RevokedTokensRepositoryImp implements RevokedTokensRepository {
  final PostgresService pg;

  const RevokedTokensRepositoryImp(this.pg);

  @override
  AsyncResult<RevokedTokenEntity> deleteOne(String token) async {
    try {
      final result = await pg.conn.execute(
        Sql.indexed('DELETE FROM revoked_tokens WHERE token = ? RETURNING *;', substitution: '?'),
        parameters: [token],
      );
      if (result.isEmpty) return Error(NotFoundException('Revoked token not found!'));
      return Success(RevokedTokenEntity.fromJson(result[0].toColumnMap()));
    } on PgException catch (e) {
      return Error(InternalServerException(e.message, 'delete_one_revoked_token'));
    } on ApiException catch (e) {
      return Error(e);
    }
  }

  @override
  AsyncResult<RevokedTokenEntity> findOne(String token) async {
    try {
      final result = await pg.conn.execute(
        Sql.indexed('SELECT * FROM revoked_tokens WHERE token = ?;', substitution: '?'),
        parameters: [token],
      );
      if (result.isEmpty) return Error(NotFoundException('Revoked token not found!'));
      return Success(RevokedTokenEntity.fromJson(result[0].toColumnMap()));
    } on PgException catch (e) {
      return Error(InternalServerException(e.message, 'find_one_revoked_token'));
    } on ApiException catch (e) {
      return Error(e);
    }
  }

  @override
  AsyncResult<RevokedTokenEntity> insertOne(String token) async {
    try {
      final result = await pg.conn.execute(
        Sql.indexed('INSERT INTO revoked_tokens (token) VALUES (?) RETURNING *;', substitution: '?'),
        parameters: [token],
      );
      return Success(RevokedTokenEntity.fromJson(result[0].toColumnMap()));
    } on PgException catch (e) {
      return Error(InternalServerException(e.message, 'insert_one_revoked_token'));
    } on ApiException catch (e) {
      return Error(e);
    }
  }
}

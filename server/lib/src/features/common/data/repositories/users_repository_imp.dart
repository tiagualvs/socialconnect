import 'package:postgres/postgres.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:server/src/core/result.dart';
import 'package:server/src/features/common/data/services/postgres_service.dart';
import 'package:server/src/features/common/domain/entities/page_entity.dart';
import 'package:server/src/features/common/domain/entities/user_entity.dart';
import 'package:tempoid/tempoid.dart';

import 'users_repository.dart';

class UsersRepositoryImp implements UsersRepository {
  final PostgresService _pg;

  const UsersRepositoryImp(this._pg);

  @override
  AsyncResult<UserEntity> deleteOne(String id) async {
    try {
      final result = await _pg.conn.execute(
        Sql.indexed('DELETE FROM users WHERE id = ? RETURNING *;', substitution: '?'),
        parameters: [id],
      );

      if (result.isEmpty) {
        throw NotFoundException('User not found!', 'delete_one_user');
      }

      return Success(UserEntity.fromRow(result[0]));
    } on ApiException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(InternalServerException(e.toString(), 'insert_one_user'));
    }
  }

  @override
  AsyncResult<PageEntity<UserEntity>> findMany(FindManyUsersParams params) async {
    try {
      final [r1, r2] = await _pg.conn.runTx(
        (tx) async {
          return await [
            tx.execute(
              Sql.indexed('SELECT * FROM users OFFSET ? LIMIT ?;', substitution: '?'),
              parameters: params.values,
            ),
            tx.execute(Sql.indexed('SELECT COUNT(*) FROM users;')),
          ].wait;
        },
      );

      return Success(
        PageEntity(
          page: params.offset,
          perPage: params.limit,
          total: r1.length,
          data: r1.map(UserEntity.fromRow).toList(),
          hasNext: r2[0][0] as int > params.offset + params.limit,
          hasPrevious: params.offset > 0,
        ),
      );
    } on ApiException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(InternalServerException(e.toString(), 'insert_one_user'));
    }
  }

  @override
  AsyncResult<UserEntity> findOne(String id) async {
    try {
      final result = await _pg.conn.execute(
        Sql.indexed('SELECT * FROM users WHERE id = ?;', substitution: '?'),
        parameters: [id],
      );

      if (result.isEmpty) {
        throw NotFoundException('User not found!', 'find_one_user');
      }

      return Success(UserEntity.fromRow(result[0]));
    } on ApiException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(InternalServerException(e.toString(), 'insert_one_user'));
    }
  }

  @override
  AsyncResult<UserEntity> findOneByEmail(String email) async {
    try {
      final result = await _pg.conn.execute(
        Sql.indexed('SELECT * FROM users WHERE email = ?;', substitution: '?'),
        parameters: [email],
      );

      if (result.isEmpty) {
        throw NotFoundException('User not found!', 'find_one_user');
      }

      return Success(UserEntity.fromRow(result[0]));
    } on ApiException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(InternalServerException(e.toString(), 'insert_one_user'));
    }
  }

  @override
  AsyncResult<UserEntity> insertOne(InsertOneUserParams params) async {
    try {
      final result = await _pg.conn.execute(
        Sql.indexed(
          'INSERT INTO users (id, name, username, email, password) VALUES (?, ?, ?, ?, ?) RETURNING *;',
          substitution: '?',
        ),
        parameters: [TempoId.generateString(), ...params.values],
      );

      if (result.isEmpty) {
        throw Error(InternalServerException('Failed to insert user!', 'insert_one_user'));
      }

      return Success(UserEntity.fromRow(result[0]));
    } on ApiException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(InternalServerException(e.toString(), 'insert_one_user'));
    }
  }

  @override
  AsyncResult<UserEntity> updateOne(UpdateOneUserParams params) async {
    try {
      final result = await _pg.conn.execute(
        Sql.indexed('UPDATE users SET ${params.keys.map((k) => '$k = ?').join(', ')} WHERE id = ? RETURNING *;'),
        parameters: params.values,
      );

      if (result.isEmpty) {
        throw NotFoundException('User not found!', 'update_one_user');
      }

      return Success(UserEntity.fromRow(result[0]));
    } on ApiException catch (e) {
      return Error(e);
    } on Exception catch (e) {
      return Error(InternalServerException(e.toString(), 'insert_one_user'));
    }
  }
}

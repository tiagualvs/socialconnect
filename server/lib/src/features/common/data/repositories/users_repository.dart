import 'package:server/src/core/result.dart';
import 'package:server/src/features/common/domain/entities/page_entity.dart';
import 'package:server/src/features/common/domain/entities/user_entity.dart';

abstract interface class UsersRepository {
  AsyncResult<UserEntity> insertOne(InsertOneUserParams params);
  AsyncResult<PageEntity<UserEntity>> findMany(FindManyUsersParams params);
  AsyncResult<UserEntity> findOne(String id);
  AsyncResult<UserEntity> findOneByEmail(String email);
  AsyncResult<UserEntity> updateOne(UpdateOneUserParams params);
  AsyncResult<UserEntity> deleteOne(String id);
}

class InsertOneUserParams {
  final String name;
  final String username;
  final String email;
  final String password;

  const InsertOneUserParams({required this.name, required this.username, required this.email, required this.password});

  List<Object?> get values => [name, username, email, password];
}

class FindManyUsersParams {
  final int offset;
  final int limit;

  const FindManyUsersParams({required this.offset, required this.limit});

  List<Object?> get values => [offset, limit];
}

class UpdateOneUserParams {
  final String id;
  final String? name;
  final String? email;
  final String? password;
  final String? Function()? image;
  final bool? enabled;

  const UpdateOneUserParams(
    this.id, {
    this.name,
    this.email,
    this.password,
    this.image,
    this.enabled,
  });

  List<String> get keys => [
    if (name != null) 'name',
    if (email != null) 'email',
    if (password != null) 'password',
    if (image != null) 'image',
    if (enabled != null) 'enabled',
  ];

  List<Object?> get values => [
    id,
    if (name != null) name,
    if (email != null) email,
    if (password != null) password,
    if (image != null) image?.call(),
    if (enabled != null) enabled,
  ];
}

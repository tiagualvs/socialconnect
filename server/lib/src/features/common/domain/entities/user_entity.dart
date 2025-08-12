import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';
part 'user_entity.g.dart';

@freezed
abstract class UserEntity with _$UserEntity {
  const UserEntity._();

  const factory UserEntity({
    required String id,
    required String name,
    required String username,
    required String email,
    required String password,
    String? image,
    @Default(true) bool enabled,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) => _$UserEntityFromJson(json);

  factory UserEntity.fromRow(List row) {
    final [
      id as String,
      name as String,
      username as String,
      email as String,
      password as String,
      image as String?,
      enabled as bool,
      createdAt as DateTime,
      updatedAt as DateTime,
    ] = row;

    return UserEntity(
      id: id,
      name: name,
      username: username,
      email: email,
      password: password,
      image: image,
      enabled: enabled,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

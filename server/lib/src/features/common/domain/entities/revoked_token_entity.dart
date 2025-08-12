import 'package:freezed_annotation/freezed_annotation.dart';

part 'revoked_token_entity.freezed.dart';
part 'revoked_token_entity.g.dart';

@freezed
abstract class RevokedTokenEntity with _$RevokedTokenEntity {
  const RevokedTokenEntity._();

  const factory RevokedTokenEntity({
    required String token,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _RevokedTokenEntity;

  factory RevokedTokenEntity.fromJson(Map<String, dynamic> json) => _$RevokedTokenEntityFromJson(json);
}

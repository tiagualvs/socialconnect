// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revoked_token_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RevokedTokenEntity _$RevokedTokenEntityFromJson(Map<String, dynamic> json) =>
    _RevokedTokenEntity(
      token: json['token'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$RevokedTokenEntityToJson(_RevokedTokenEntity instance) =>
    <String, dynamic>{
      'token': instance.token,
      'created_at': instance.createdAt.toIso8601String(),
    };

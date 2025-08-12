import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:server/src/core/exceptions.dart';

part 'refresh_token_dto.freezed.dart';
part 'refresh_token_dto.g.dart';

@freezed
abstract class RefreshTokenDto with _$RefreshTokenDto {
  const RefreshTokenDto._();

  const factory RefreshTokenDto({
    @JsonKey(name: 'refresh_token') required String refreshToken,
  }) = _RefreshTokenDto;

  factory RefreshTokenDto.fromJson(Map<String, dynamic> json) => _$RefreshTokenDtoFromJson(json);

  void validate() {
    if (refreshToken.isEmpty) throw BadRequestException('Refresh token is required');

    if (!RegExp(r'^([a-zA-Z0-9_=]+)\.([a-zA-Z0-9_=]+)\.([a-zA-Z0-9_\-\+\/=]*)').hasMatch(refreshToken)) {
      throw BadRequestException('Invalid refresh token');
    }
  }
}

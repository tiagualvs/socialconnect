import 'package:bcrypt/bcrypt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:server/src/core/exceptions.dart';

part 'sign_in_dto.freezed.dart';
part 'sign_in_dto.g.dart';

@freezed
abstract class SignInDto with _$SignInDto {
  const SignInDto._();

  const factory SignInDto({
    required String email,
    required String password,
  }) = _SignInDto;

  factory SignInDto.fromJson(Map<String, dynamic> json) => _$SignInDtoFromJson(json);

  void validate() {
    if (email.isEmpty) throw BadRequestException('Email is required');
    if (password.isEmpty) throw BadRequestException('Password is required');
  }

  bool passwordMatch(String hash) {
    return BCrypt.checkpw(password, hash);
  }
}

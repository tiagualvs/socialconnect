import 'package:bcrypt/bcrypt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:server/src/features/common/data/repositories/users_repository.dart';

part 'sign_up_dto.freezed.dart';
part 'sign_up_dto.g.dart';

@freezed
abstract class SignUpDto with _$SignUpDto {
  const SignUpDto._();

  const factory SignUpDto({
    required String name,
    required String username,
    required String email,
    required String password,
  }) = _SignUpDto;

  factory SignUpDto.fromJson(Map<String, dynamic> json) => _$SignUpDtoFromJson(json);

  InsertOneUserParams toParams() {
    final hash = BCrypt.hashpw(password, BCrypt.gensalt());
    return InsertOneUserParams(name: name, username: username, email: email, password: hash);
  }

  void validate() {
    if (name.isEmpty) throw BadRequestException('Name is required');
    if (username.isEmpty) throw BadRequestException('Username is required');
    if (email.isEmpty) throw BadRequestException('Email is required');
    if (password.isEmpty) throw BadRequestException('Password is required');
  }
}

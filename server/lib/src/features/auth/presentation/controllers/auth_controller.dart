import 'package:get_it/get_it.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:server/src/features/auth/data/dtos/refresh_token_dto.dart';
import 'package:server/src/features/auth/data/dtos/sign_in_dto.dart';
import 'package:server/src/features/auth/data/dtos/sign_up_dto.dart';
import 'package:server/src/features/common/data/repositories/revoked_tokens_repository.dart';
import 'package:server/src/features/common/data/repositories/users_repository.dart';
import 'package:server/src/features/common/data/services/jwt_service.dart';
import 'package:shelf_enhanced/shelf_enhanced.dart';

class AuthController extends Controller {
  late final JwtService _jwtService;
  late final UsersRepository _usersRepository;
  late final RevokedTokensRepository _revokedTokensRepository;

  AuthController() : super('/auth') {
    _jwtService = GetIt.instance.get<JwtService>();
    _usersRepository = GetIt.instance.get<UsersRepository>();
    _revokedTokensRepository = GetIt.instance.get<RevokedTokensRepository>();
  }

  @override
  void setup(Register register) {
    register.post('/sign-up', signUp);
    register.post('/sign-in', signIn);
    register.post('/sign-out', signOut);
    register.post('/refresh', refresh);
  }

  Future<Response> signUp(Request request) async {
    final dto = SignUpDto.fromJson(await request.readJson())..validate();

    final result = await _usersRepository.insertOne(dto.toParams());

    return result.fold(
      (user) {
        return Json.created(
          body: {
            'user': user.toJson(),
            'access_token': _jwtService.createAccessToken(user.id),
            'refresh_token': _jwtService.createRefreshToken(user.id),
            'expires_in': 3600,
          },
        );
      },
      (error) {
        return error.toResponse();
      },
    );
  }

  Future<Response> signIn(Request request) async {
    final dto = SignInDto.fromJson(await request.readJson())..validate();

    final result = await _usersRepository.findOneByEmail(dto.email.toLowerCase());

    return result.fold(
      (user) {
        if (!dto.passwordMatch(user.password)) {
          throw UnauthorizedException('Invalid password!', 'wrong_password');
        }

        return Json.created(
          body: {
            'user': user.toJson(),
            'access_token': _jwtService.createAccessToken(user.id),
            'refresh_token': _jwtService.createRefreshToken(user.id),
            'expires_in': 3600,
          },
        );
      },
      (error) {
        return error.toResponse();
      },
    );
  }

  Future<Response> signOut(Request request) async {
    final sub = request.get<String>('sub');

    if (sub == null) throw UnauthorizedException('Unauthorized');

    final r0 = await _revokedTokensRepository.insertOne(sub);

    if (r0.isError()) return r0.getError().toResponse();

    return Json.ok();
  }

  Future<Response> refresh(Request request) async {
    final dto = RefreshTokenDto.fromJson(await request.readJson())..validate();

    final payload = _jwtService.verifyToken(dto.refreshToken);

    final typ = payload['typ'] as String? ?? '';

    if (typ != 'refresh') throw UnauthorizedException('Invalid refresh token');

    final sub = payload['sub'] as String? ?? '';

    if (sub.isEmpty) throw UnauthorizedException('Invalid refresh token');

    final jti = payload['jti'] as String? ?? '';

    if (jti.isEmpty) throw UnauthorizedException('Invalid refresh token');

    final r0 = await _revokedTokensRepository.findOne(jti);

    if (r0.isError() && r0.getError() is! NotFoundException) return r0.getError().toResponse();

    final r1 = await _usersRepository.findOne(sub);

    return r1.fold(
      (user) async {
        final r2 = await _revokedTokensRepository.insertOne(jti);

        if (r2.isError()) return r2.getError().toResponse();

        return Json.created(
          body: {
            'access_token': _jwtService.createAccessToken(user.id),
            'refresh_token': _jwtService.createRefreshToken(user.id),
            'expires_in': 3600,
          },
        );
      },
      (error) {
        return error.toResponse();
      },
    );
  }
}

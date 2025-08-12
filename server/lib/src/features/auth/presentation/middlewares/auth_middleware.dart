import 'package:get_it/get_it.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:server/src/features/common/data/services/jwt_service.dart';
import 'package:shelf_enhanced/shelf_enhanced.dart';

Middleware authMiddleware() {
  final jwtService = GetIt.instance.get<JwtService>();

  return (handler) {
    return (request) async {
      final token = request.headers['Authorization']?.split('Bearer ').last;

      if (token == null) throw UnauthorizedException('Unauthorized');

      final payload = jwtService.verifyToken(token);

      final typ = payload['typ'] as String? ?? '';

      if (typ != 'access') throw UnauthorizedException('Unauthorized');

      final sub = payload['sub'] as String? ?? '';

      if (sub.isEmpty) throw UnauthorizedException('Unauthorized');

      final jti = payload['jti'] as String? ?? '';

      if (jti.isEmpty) throw UnauthorizedException('Unauthorized');

      final changed = request.change(context: {'user': sub});

      return handler(changed);
    };
  };
}

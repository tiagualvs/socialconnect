import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:tempoid/tempoid.dart';

class JwtService {
  late final RSAPrivateKey _privateKey;
  late final RSAPublicKey _publicKey;

  JwtService(String privateString, String publicString) {
    _privateKey = RSAPrivateKey(privateString.replaceAll(r'\n', '\n'));
    _publicKey = RSAPublicKey(publicString.replaceAll(r'\n', '\n'));
  }

  String createAccessToken(String sub) {
    try {
      return JWT(
        {'typ': 'token'},
        subject: sub,
        issuer: 'social-connect',
        jwtId: TempoId.generateString(),
      ).sign(_privateKey, expiresIn: Duration(minutes: 15), algorithm: JWTAlgorithm.RS256);
    } on ApiException {
      rethrow;
    } on JWTException catch (e) {
      throw UnauthorizedException(e.message);
    } on Exception catch (e) {
      throw UnauthorizedException(e.toString());
    }
  }

  String createRefreshToken(String sub) {
    try {
      return JWT(
        {'typ': 'refresh'},
        subject: sub,
        issuer: 'social-connect',
        jwtId: TempoId.generateString(),
      ).sign(_privateKey, expiresIn: Duration(days: 7), algorithm: JWTAlgorithm.RS256);
    } on ApiException {
      rethrow;
    } on JWTException catch (e) {
      throw UnauthorizedException(e.message);
    } on Exception catch (e) {
      throw UnauthorizedException(e.toString());
    }
  }

  Map<String, dynamic> verifyToken(String token) {
    try {
      final jwt = JWT.verify(token, _publicKey);
      final payload = Map<String, dynamic>.from(jwt.payload);
      return payload;
    } on ApiException {
      rethrow;
    } on JWTException catch (e) {
      throw UnauthorizedException(e.message);
    } on Exception catch (e) {
      throw UnauthorizedException(e.toString());
    }
  }
}

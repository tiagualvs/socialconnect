import 'package:server/src/core/result.dart';
import 'package:server/src/features/common/domain/entities/revoked_token_entity.dart';

abstract interface class RevokedTokensRepository {
  AsyncResult<RevokedTokenEntity> insertOne(String token);
  AsyncResult<RevokedTokenEntity> findOne(String token);
  AsyncResult<RevokedTokenEntity> deleteOne(String token);
}

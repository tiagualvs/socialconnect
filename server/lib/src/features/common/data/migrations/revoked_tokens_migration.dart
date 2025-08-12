import 'package:migrator/migrator.dart';

class RevokedTokensMigration extends Migration {
  const RevokedTokensMigration() : super(3);

  @override
  void up(Builder builder) {
    builder.alterTable('revoked_tokens').dropColumn('jti');

    builder.alterTable('revoked_tokens').addColumn('token', Text());

    builder.alterTable('revoked_tokens').addConstraint(PrimaryKey(['token']));
  }

  @override
  void down(Builder builder) {
    builder.alterTable('revoked_tokens').dropColumn('token');

    builder.alterTable('revoked_tokens').addColumn('jti', Varchar(21));

    builder.alterTable('revoked_tokens').addConstraint(PrimaryKey(['jti']));
  }
}

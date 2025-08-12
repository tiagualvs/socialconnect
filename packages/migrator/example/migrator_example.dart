import 'package:migrator/migrator.dart';

void main() async {
  final migration = MigrationV1();

  final builder = Builder();

  migration.up(builder);

  print(builder.toString());

  builder.reset();

  migration.down(builder);

  print(builder.toString());
}

class MigrationV1 extends Migration {
  const MigrationV1() : super(1);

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

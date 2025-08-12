import 'package:migrator/migrator.dart';

class StarterMigration extends Migration {
  StarterMigration() : super(1);

  @override
  void up(Builder builder) {
    builder.raw(r'''CREATE OR REPLACE FUNCTION update_modified_column()   
RETURNS TRIGGER AS $$
BEGIN
    NEW.modified = now();
    RETURN NEW;   
END;
$$ language 'plpgsql';''');

    builder
        .table('users')
        .column('id', Varchar(21), primaryKey: true)
        .column('name', Varchar())
        .column('username', Varchar(24), unique: true)
        .column('email', Varchar(), unique: true)
        .column('password', Varchar())
        .column('image', Varchar(), nullable: true)
        .column('enabled', Boolean(), defaultValue: DefaultValue(true))
        .column('created_at', Timestamp(), defaultValue: DefaultNow())
        .column('updated_at', Timestamp(), defaultValue: DefaultNow());

    builder.raw('''CREATE OR REPLACE TRIGGER update_modified_column_users
BEFORE UPDATE ON users
FOR EACH ROW EXECUTE PROCEDURE update_modified_column();''');

    builder
        .table('revoked_tokens')
        .column('jti', Varchar(21), primaryKey: true)
        .column('created_at', Timestamp(), defaultValue: DefaultNow());
  }

  @override
  void down(Builder builder) {
    builder.raw('DROP FUNCTION IF EXISTS update_modified_column CASCADE;');
    builder.table('users').drop();
    builder.table('revoked_tokens').drop();
  }
}

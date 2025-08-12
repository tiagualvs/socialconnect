import 'package:migrator/migrator.dart';

class EmailLowercaseMigration extends Migration {
  EmailLowercaseMigration() : super(4);

  @override
  void up(Builder builder) {
    builder.raw(r'''CREATE OR REPLACE FUNCTION lowercase_email()
RETURNS TRIGGER AS $$
BEGIN
    NEW.email := LOWER(NEW.email);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_lowercase_email
BEFORE INSERT OR UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION lowercase_email();''');
  }

  @override
  void down(Builder builder) {
    builder.raw('DROP TRIGGER IF EXISTS trg_lowercase_email CASCADE;');
    builder.raw('DROP FUNCTION IF EXISTS lowercase_email CASCADE;');
  }
}

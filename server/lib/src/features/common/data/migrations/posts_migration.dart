import 'package:migrator/migrator.dart';

class PostsMigration extends Migration {
  const PostsMigration() : super(2);

  @override
  void up(Builder builder) {
    builder
        .table('posts')
        .column('id', Varchar(21), primaryKey: true)
        .column('title', Varchar(), nullable: true)
        .column('content', Varchar())
        .column('user_id', Varchar(21))
        .column('created_at', Timestamp(), defaultValue: DefaultNow())
        .column('updated_at', Timestamp(), defaultValue: DefaultNow())
        .constraint(ForeignKey(['user_id'], 'users', ['id']));

    builder.raw('''CREATE OR REPLACE TRIGGER update_modified_column_posts
BEFORE UPDATE ON posts
FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
''');

    builder
        .table('comments')
        .column('id', Varchar(21), primaryKey: true)
        .column('content', Varchar())
        .column('user_id', Varchar(21))
        .column('post_id', Varchar(21))
        .column('comment_id', Varchar(21), nullable: true)
        .column('created_at', Timestamp(), defaultValue: DefaultNow())
        .column('updated_at', Timestamp(), defaultValue: DefaultNow())
        .constraint(ForeignKey(['user_id'], 'users', ['id']))
        .constraint(ForeignKey(['post_id'], 'posts', ['id']))
        .constraint(ForeignKey(['comment_id'], 'comments', ['id']));

    builder.raw('''CREATE OR REPLACE TRIGGER update_modified_column_comments
BEFORE UPDATE ON comments
FOR EACH ROW EXECUTE PROCEDURE update_modified_column();
''');
  }

  @override
  void down(Builder builder) {
    builder.table('comments').drop();
    builder.table('posts').drop();
  }
}

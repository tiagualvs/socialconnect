import 'builder.dart';

abstract class Migration {
  final int version;

  const Migration(this.version);

  void up(Builder builder);
  void down(Builder builder);
}

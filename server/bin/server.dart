import 'package:server/server.dart';
import 'package:server/src/core/exceptions.dart';
import 'package:server/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:shelf_enhanced/shelf_enhanced.dart' hide Server;

void main(List<String> arguments) async {
  await Server.config();

  final app = createApp(prefix: '/api/v1');

  app.controller(AuthController());

  app.exceptionHandler<ApiException>(ApiExceptionHandler());

  await app.start(address: '0.0.0.0', port: 8080);

  print('Server started on http://localhost:8080/api/v1');
}

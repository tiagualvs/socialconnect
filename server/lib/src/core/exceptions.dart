import 'dart:async';
import 'dart:io';

import 'package:shelf_enhanced/shelf_enhanced.dart';

sealed class ApiException implements Exception {
  final int statusCode;
  final String message;
  final String? details;

  const ApiException(this.statusCode, this.message, [this.details]);

  Response toResponse() {
    return Json(
      statusCode,
      body: {
        'message': message,
        if (details != null) 'details': details,
      },
    );
  }
}

final class BadRequestException extends ApiException {
  const BadRequestException(String message, [String? details]) : super(HttpStatus.badRequest, message, details);
}

final class UnauthorizedException extends ApiException {
  const UnauthorizedException(String message, [String? details]) : super(HttpStatus.unauthorized, message, details);
}

final class ForbiddenException extends ApiException {
  const ForbiddenException(String message, [String? details]) : super(HttpStatus.forbidden, message, details);
}

final class NotFoundException extends ApiException {
  const NotFoundException(String message, [String? details]) : super(HttpStatus.notFound, message, details);
}

final class ConflictException extends ApiException {
  const ConflictException(String message, [String? details]) : super(HttpStatus.conflict, message, details);
}

final class InternalServerException extends ApiException {
  const InternalServerException(String message, [String? details])
    : super(HttpStatus.internalServerError, message, details);
}

final class ServiceUnavailableException extends ApiException {
  const ServiceUnavailableException(String message, [String? details])
    : super(HttpStatus.serviceUnavailable, message, details);
}

class ApiExceptionHandler extends ExceptionHandler<ApiException> {
  @override
  FutureOr<Response> handler(ApiException exception) {
    return exception.toResponse();
  }
}

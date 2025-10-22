import 'error_model.dart';
import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;

class OfflineException implements Exception {}

class ServerException implements Exception {}

class WrongDataException implements Exception {}

class ServerWithReturnedMessageException implements Exception {
  final ErrorModel errorModel;

  ServerWithReturnedMessageException({required this.errorModel});

  @override
  String toString() => errorModel.errorMessage;
}

void handleHttpExceptions(http.Response response) {
  switch (response.statusCode) {
    case 200:
      return;
    case 201:
      return;
    case 400:
    case 401:
    case 403:
    case 404:
    case 409:
    case 422:
    case 500:
    case 504:
      final data = _safeDecode(response.body);
      throw ServerWithReturnedMessageException(
          errorModel: ErrorModel.fromJson(data));
    default:
      throw ServerWithReturnedMessageException(
        errorModel: ErrorModel(
          errorMessage: 'Unhandled status code: ${response.statusCode}',
        ),
      );
  }
}

Map<String, dynamic> _safeDecode(String body) {
  try {
    return jsonDecode(body) as Map<String, dynamic>;
  } catch (_) {
    return {'errorMessage': 'Unexpected response body: $body'};
  }
}

Future<http.Response> safeHttpRequest(
    Future<http.Response> Function() request) async {
  try {
    final response = await request().timeout(const Duration(seconds: 10));
    handleHttpExceptions(response);
    return response;
  } on SocketException {
    throw OfflineException();
  } on TimeoutException {
    throw ServerException();
  } catch (e) {
    throw ServerWithReturnedMessageException(
      errorModel: ErrorModel(errorMessage: e.toString()),
    );
  }
}

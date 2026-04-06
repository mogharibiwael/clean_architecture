import 'dart:convert';
import 'package:clean_archi/core/networking/api_links.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'failure.dart';

class Api {
  final http.Client client;
  Api({http.Client? client}) : client = client ?? http.Client();


  // GET method
  Future<Either<Failure, T>> getData<T>({
    required Map<String, dynamic> variables,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final uri = Uri.parse(ApiLinks.baseUrl).replace(
        queryParameters: variables.isNotEmpty ? variables : {},
      );
      
      print("uri");
      print(uri);
      print("uri");
      final response = await client.get(uri);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return _handleResult(response.body, fromJson);
      } else {
        return Left(ServerFailure(response.body));
      }
    } catch (e) {
      return Left(_handleException(e));
    }
  }

  // Handle result
  Either<Failure, T> _handleResult<T>(
      String body,
      T Function(Map<String, dynamic>) fromJson,
      ) {
    try {
      final Map<String, dynamic> json = jsonDecode(body);
      final data = fromJson(json);
      return Right(data);
    } catch (e, stackTrace) {
      print('Failed to parse response: $e');
      print('Stack Trace: $stackTrace');
      print('Raw Body: $body');
      return Left(_handleException(e));
    }
  }

  // Handle exceptions
  Failure _handleException(Object exception) {
    final error = exception.toString();

    if (error.contains('FormatException') ||
        error.contains('Unexpected character')) {
      return const ServerFailure('Server returned invalid data.');
    }

    if (error.contains('SocketException') ||
        error.contains('Failed host lookup')) {
      return const NetworkFailure('Please check your internet connection.');
    }

    return UnknownFailure(error);
  }
}
import 'package:dio/dio.dart';

import '../models/models.dart';

/// Public sample product API: https://dummyjson.com/docs/products
class ProductsApi {
  static const pageSize = 20;
  static const _timeout = Duration(seconds: 20);

  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://dummyjson.com', connectTimeout: _timeout, receiveTimeout: _timeout),
  );

  /// Returns either an error message or the requested page.
  Future<(String?, ProductsPage?)> products({required int skip, int limit = pageSize}) async {
    try {
      final response = await _dio.get<Object?>('/products', queryParameters: {'skip': skip, 'limit': limit});
      return (null, ProductsPage.fromJson(response.data));
    } on DioException catch (error) {
      return (_message(error), null);
    } catch (_) {
      return ('Unexpected response from server.', null);
    }
  }

  String _message(DioException error) {
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => 'Connection timeout. Please try again.',
      DioExceptionType.connectionError => 'No internet connection. Please check your network.',
      DioExceptionType.badResponse => 'Server error: ${error.response?.statusCode ?? ''}',
      _ => 'Something went wrong. Please try again.',
    };
  }
}

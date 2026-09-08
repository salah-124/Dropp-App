import 'package:dio/dio.dart';
import 'package:dropp_app/core/network/api_exceptions.dart';
import 'package:dropp_app/core/network/dio_client.dart';

class ApiServices {
  final DioClient _dioClient = DioClient();
  Future<dynamic> get(String endpoint, {Map<String, dynamic>? data}) async {
    try {
      final response = await _dioClient.dio.get(endpoint, data: data);
      print('Response data: ${response.data}');

      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await _dioClient.dio.post(endpoint, data: data);
      print('Response data: ${response.data}');
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await _dioClient.dio.put(endpoint, data: data);
      print('Response data: ${response.data}');

      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  Future<dynamic> delete(String endpoint) async {
    try {
      final response = await _dioClient.dio.delete(endpoint);
      print('Response data: ${response.data}');

      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }
}

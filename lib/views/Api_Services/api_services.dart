import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../utils/app_url.dart';

class APIClient {
  Dio _dio = Dio();

  APIClient() {
    BaseOptions baseOptions = BaseOptions(
      receiveTimeout: const Duration(seconds: 50),
      connectTimeout: const Duration(seconds: 50),
      baseUrl: AppUrl.baseUrl,
      maxRedirects: 2,
    );
    _dio = Dio(baseOptions);
    if (kDebugMode) {
      print("****-------------------------------------------------------------${baseOptions.baseUrl}");
    }
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      error: true,
      request: true,
      requestHeader: true,
      responseBody: true,
      responseHeader: true,
    ));
  }





  /// For GET request.
  Future<Response> get({
    required String url,
    Map<String, dynamic>? headers,
  }) async {

    try {
      final response = await _dio.get(
        url,
        options: Options(
          responseType: ResponseType.json,
          headers: headers,
        ),
      );
      return response;
    } on DioException catch (error) {
      if (kDebugMode) {
        print("Error in GET request: ${error.message}");
      }
      rethrow;
    }
  }



  /// For POST request with optional baseUrl.
  Future<Response> post({
    required String url,
    dynamic params,
    Map<String, dynamic>? headers,
    String? baseUrl,
  }) async {


    debugPrint('token her.....:$headers');
    try {
      // Determine the full URL
      String fullUrl;
      if (baseUrl != null) {
        // If baseUrl is provided, combine it with the endpoint
        fullUrl = baseUrl.endsWith('/') ? '$baseUrl${url.startsWith('/') ? url.substring(1) : url}' : '$baseUrl/${url.startsWith('/') ? url.substring(1) : url}';
      } else if (url.startsWith('http://') || url.startsWith('https://')) {
        // If url is a full URL, use it directly
        fullUrl = url;
      } else {
        // Otherwise, use the default baseUrl from Dio
        fullUrl = url;
      }

      final response = await _dio.post(
        fullUrl,
        data: params,
        options: Options(
          responseType: ResponseType.json,
          headers: headers ?? {
            'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
          },
        ),
      );
      if (kDebugMode) {
        print("Full request URL: ${response.requestOptions.uri}");
      }
      return response;
    } on DioException catch (error) {
      if (kDebugMode) {
        print("Error in POST request: ${error.message}");
        if (error.response != null) {
          try {
            Map<String, dynamic> map = jsonDecode(error.response.toString());
            print("Error details: ${map['message'] ?? map['error'] ?? 'Unknown error'}");
          } catch (_) {
            print("Error response: ${error.response.toString()}");
          }
        }
      }
      rethrow;
    }
  }


/*

  /// For DELETE request.
  Future<Response> delete({required String url, dynamic params}) async {
    try {
      final response = await _dio.delete(
        url,
        data: params,
        options: Options(
          responseType: ResponseType.json,
        ),
      );
      return response;
    } on DioException catch (error) {
      if (kDebugMode) {
        print("Error in DELETE request: ${error.message}");
        if (error.response != null) {
          try {
            Map<String, dynamic> map = jsonDecode(error.response.toString());
            print("Error details: ${map['message'] ?? map['error'] ?? 'Unknown error'}");
          } catch (_) {
            print("Error response: ${error.response.toString()}");
          }
        }
      }
      rethrow;
    }
  }

  /// For PATCH request.
  Future<Response> patch({required String url, dynamic params}) async {
    try {
      final response = await _dio.patch(
        url,
        data: params,
        options: Options(
          responseType: ResponseType.json,
        ),
      );
      return response;
    } on DioException catch (error) {
      if (kDebugMode) {
        print("Error in PATCH request: ${error.message}");
        if (error.response != null) {
          try {
            Map<String, dynamic> map = jsonDecode(error.response.toString());
            print("Error details: ${map['message'] ?? map['error'] ?? 'Unknown error'}");
          } catch (_) {
            print("Error response: ${error.response.toString()}");
          }
        }
      }
      rethrow;
    }
  }

  /// For PUT request.
  Future<Response> put({required String url, dynamic params}) async {
    try {
      final response = await _dio.put(
        url,
        data: params,
        options: Options(
          responseType: ResponseType.json,
        ),
      );
      return response;
    } on DioException catch (error) {
      if (kDebugMode) {
        print("Error in PUT request: ${error.message}");
        if (error.response != null) {
          try {
            Map<String, dynamic> map = jsonDecode(error.response.toString());
            print("Error details: ${map['message'] ?? map['error'] ?? 'Unknown error'}");
          } catch (_) {
            print("Error response: ${error.response.toString()}");
          }
        }
      }
      rethrow;
    }
  }

  /// For DOWNLOAD request.
  Future<Response> download(String url, String pathName, void Function(int, int)? onReceiveProgress) async {
    try {
      final response = await _dio.download(
        url,
        pathName,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException catch (error) {
      if (kDebugMode) {
        print("Error in DOWNLOAD request: ${error.message}");
      }
      rethrow;
    }
  }
*/

}
/*
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart' hide Response; // نخفي Response من get

class ApiService extends GetxService {
  late dio.Dio _dio;
  String? token; // <--- التوكن لتخزينه

  Future<ApiService> init() async {
    _dio = dio.Dio(
      dio.BaseOptions(
        baseUrl: 'http://192.168.1.156:8000/api/',
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );

    _dio.interceptors.add(dio.LogInterceptor(
      responseBody: true,
      requestBody: true,
    ));

    return this;
  }

  Future<dio.Response> get(String path, {Map<String, dynamic>? params}) async {
    return await _dio.get(
      path,
      queryParameters: params,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }

  Future<dio.Response> post(String path, Map<String, dynamic> data) async {
    return await _dio.post(
      path,
      data: data,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }

  Future<dio.Response> put(String path, Map<String, dynamic> data) async {
    return await _dio.put(
      path,
      data: data,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }

  Future<dio.Response> delete(String path) async {
    return await _dio.delete(
      path,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }
}
*/

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart' hide Response;

class ApiService extends GetxService {
  late dio.Dio _dio;
  String? token;

  Future<ApiService> init({String? baseUrl}) async {
    _dio = dio.Dio(
      dio.BaseOptions(
        baseUrl: baseUrl ?? 'http://192.168.1.156:8000/api/',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // طباعة الطلبات والاستجابات
    _dio.interceptors.add(
      dio.LogInterceptor(requestBody: true, responseBody: true),
    );

    // إضافة Authorization header إذا كان التوكن موجود
    _dio.interceptors.add(
      dio.InterceptorsWrapper(
        onRequest: (options, handler) {
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (e, handler) {
          print("API Error: ${e.response?.statusCode} - ${e.message}");
          return handler.next(e);
        },
      ),
    );

    return this;
  }

  Future<dio.Response> get(String path, {Map<String, dynamic>? params}) async {
    return await _dio.get(
      path,
      queryParameters: params,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }

  Future<dio.Response> post(String path, Map<String, dynamic> data) async {
    return await _dio.post(
      path,
      data: data,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }

  Future<dio.Response> put(String path, Map<String, dynamic> data) async {
    return await _dio.put(
      path,
      data: data,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }

  Future<dio.Response> delete(String path) async {
    return await _dio.delete(
      path,
      options: dio.Options(
        headers: token != null ? {'Authorization': 'Bearer $token'} : null,
      ),
    );
  }
}

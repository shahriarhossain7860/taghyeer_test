import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<Response> login(String username, String password) async {
    return await _dio.post(
      "/auth/login",
      data: {"username": username, "password": password, "expiresInMins": 30},
    );
  }

  Future<Response> getProducts(int skip) async {
    return await _dio.get("/products?limit=10&skip=$skip");
  }

  Future<Response> getPosts(int skip) async {
    return await _dio.get("/posts?limit=10&skip=$skip");
  }
}

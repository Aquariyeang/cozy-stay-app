import 'package:dio/dio.dart';

class DioClientService {
  DioClientService._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://192.168.20.46/api",
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
  }

  static final DioClientService _instance = DioClientService._internal();

  factory DioClientService() => _instance;

  late final Dio dio;
}

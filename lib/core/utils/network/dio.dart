import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DioClientService {
  DioClientService._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: dotenv.env['API_BASE_URL'].toString(),
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${dotenv.env['API_TOKEN']}',
        },
      ),
    );
  }

  static final DioClientService _instance = DioClientService._internal();
  static const int limit = 5;

  factory DioClientService() => _instance;

  late final Dio dio;
}

import 'package:cozy_stay/data/models/category_model.dart';
import 'package:cozy_stay/utils/constants/api_routes.dart';

import '../services/dio_client.dart';

class CategoryRepo {
  final dioClient = DioClient();
  Future<CategoryModel?> getAllCategories() async {
    try {
      final response = await dioClient.dio.get(ApiRoute.getAllCategories);
      final result = CategoryModel.fromJson(response.data);
      if (result.success == true) {
        return result;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}

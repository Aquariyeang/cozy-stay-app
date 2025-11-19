import 'package:cozy_stay/data/models/province_model.dart';
import 'package:cozy_stay/utils/constants/api_routes.dart';

import '../services/dio_client.dart';

class ProvinceRepo {
  final dioClient = DioClient();
  Future<ProvinceModel?> getAllProvinces() async {
    try {
      final response = await dioClient.dio.get(ApiRoute.getAllProvinces);
      final results = ProvinceModel.fromJson(response.data);
      if (results.success == true) {
        return results;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}

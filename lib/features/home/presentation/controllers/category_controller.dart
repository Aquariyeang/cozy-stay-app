import 'package:cozy_stay/features/home/data/models/category_model.dart';
import 'package:cozy_stay/features/home/domain/entities/category_entity.dart';
import 'package:get/get.dart';

import '../../domain/usecases/home_use_cases.dart';

class CategoryController extends GetxController {
  final HomeUseCase useCase;
  CategoryController({required this.useCase});
  RxBool isLoading = true.obs;
  var categoriesList = <CategoryEntity>[].obs;

  Future<void> fetchAllCategories() async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 5));
      final data = await useCase.getCategoriesList();
      categoriesList.addAll(data);
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    fetchAllCategories();
    super.onInit();
  }
}

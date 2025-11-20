import 'package:cozy_stay/features/home/data/models/category_model.dart';
import 'package:get/get.dart';

import '../data/repo/category_repo.dart';

class CategoryController extends GetxController {
  final categoryRepo = CategoryRepo();
  RxBool isLoading = true.obs;
  var categoriesList = <CategoryData>[].obs;

  Future<void> fetchAllCategories() async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 5));
      final data = await categoryRepo.getAllCategories();
      categoriesList.value = data!.data ?? [];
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

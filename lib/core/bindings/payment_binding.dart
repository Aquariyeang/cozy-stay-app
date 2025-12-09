import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/payment/data/data_source/payment_data_source.dart';
import 'package:cozy_stay/features/payment/data/repositories_impl/payment_repository_impl.dart';
import 'package:cozy_stay/features/payment/domain/use_case/payment_use_case.dart';
import 'package:get/get.dart';

import '../../features/payment/presentation/controllers/payment_controller.dart';

class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentController>(
      () => PaymentController(
        PaymentUseCase(
          PaymentRepositoryImpl(
            PaymentDataSource(Get.find<DioClientService>()),
          ),
        ),
      ),
    );
  }
}

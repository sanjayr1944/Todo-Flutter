import 'package:get/get.dart';
import '../../core/network/dio_client.dart';
import '../../data/datasources/product_remote_datasource.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../presentation/controllers/home/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() {
      // Typically these dependencies would be in a global init function
      final dioClient = DioClient();
      final productRemoteDataSource = ProductRemoteDataSourceImpl(dioClient: dioClient);
      final productRepository = ProductRepositoryImpl(remoteDataSource: productRemoteDataSource);
      
      return HomeController(
        GetProductsUseCase(productRepository),
      );
    });
  }
}

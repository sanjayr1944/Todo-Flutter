import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Product>> getProducts({int limit = 30, int skip = 0}) async {
    // Model implements Entity, so we can cast/return directly or map it explicitly here
    final models = await remoteDataSource.getProducts(limit: limit, skip: skip);
    return models;
  }
}

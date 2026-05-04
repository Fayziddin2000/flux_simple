import '../../core/data_state.dart';
import '../entities/product.dart';
import '../repositories/products_repository.dart';

/// One callable per intent. Trivially thin in this sample —
/// real use cases compose multiple repositories or apply business rules.
class GetProducts {
  const GetProducts(this._repository);

  final ProductsRepository _repository;

  Future<DataState<List<Product>>> call() => _repository.getProducts();
}

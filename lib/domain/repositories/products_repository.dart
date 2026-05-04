import '../../core/data_state.dart';
import '../entities/product.dart';

/// Domain-side contract. The data layer provides the implementation.
/// Use cases and BLoCs depend on this interface, never the impl.
abstract class ProductsRepository {
  Future<DataState<List<Product>>> getProducts();
}

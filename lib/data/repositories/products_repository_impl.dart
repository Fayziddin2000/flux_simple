import '../../core/api_client.dart';
import '../../core/data_state.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/products_repository.dart';
import '../models/product_model.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  const ProductsRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<DataState<List<Product>>> getProducts() async {
    try {
      final body = await _api.getJson('/products?limit=20');
      final list = (body['products'] as List)
          .map(
            (e) => ProductModel.fromJson(e as Map<String, dynamic>).toEntity(),
          )
          .toList();
      return DataSuccess(list);
    } on HttpException catch (e) {
      return DataFailure(e.message);
    } catch (e) {
      return DataFailure(e.toString());
    }
  }
}

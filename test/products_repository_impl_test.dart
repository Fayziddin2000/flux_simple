import 'package:flutter_test/flutter_test.dart';
import 'package:flux_simple/core/api_client.dart';
import 'package:flux_simple/core/data_state.dart';
import 'package:flux_simple/data/repositories/products_repository_impl.dart';
import 'package:flux_simple/domain/entities/product.dart';
import 'package:mocktail/mocktail.dart';

class _MockApi extends Mock implements ApiClient {}

void main() {
  late _MockApi api;
  late ProductsRepositoryImpl repo;

  setUp(() {
    api = _MockApi();
    repo = ProductsRepositoryImpl(api);
  });

  test('returns DataSuccess with mapped entities', () async {
    when(() => api.getJson(any())).thenAnswer(
      (_) async => {
        'products': [
          {
            'id': 1,
            'title': 'A',
            'description': 'd',
            'price': 9.99,
            'thumbnail': 't',
          },
        ],
      },
    );

    final result = await repo.getProducts();

    expect(result, isA<DataSuccess<List<Product>>>());
    final products = (result as DataSuccess<List<Product>>).data;
    expect(products.length, 1);
    expect(products.first.title, 'A');
    expect(products.first.price, 9.99);
  });

  test('returns DataFailure on HttpException', () async {
    when(() => api.getJson(any())).thenThrow(HttpException('HTTP 500'));

    final result = await repo.getProducts();

    expect(result, isA<DataFailure<List<Product>>>());
    expect((result as DataFailure<List<Product>>).message, 'HTTP 500');
  });
}

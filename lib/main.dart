import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/api_client.dart';
import 'data/repositories/products_repository_impl.dart';
import 'domain/usecases/get_products.dart';
import 'presentation/bloc/products_bloc.dart';
import 'presentation/screens/products_screen.dart';

/// Wire the layers together by hand. No DI container, no codegen —
/// this is the smallest version of `flux_starter` that still respects
/// the layer boundaries.
void main() {
  final apiClient = ApiClient();
  final repository = ProductsRepositoryImpl(apiClient);
  final getProducts = GetProducts(repository);

  runApp(FluxSimpleApp(getProducts: getProducts));
}

class FluxSimpleApp extends StatelessWidget {
  const FluxSimpleApp({super.key, required this.getProducts});

  final GetProducts getProducts;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flux_simple',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1976D2)),
      ),
      home: BlocProvider<ProductsBloc>(
        create: (_) =>
            ProductsBloc(getProducts)..add(const ProductsLoadRequested()),
        child: const ProductsScreen(),
      ),
    );
  }
}

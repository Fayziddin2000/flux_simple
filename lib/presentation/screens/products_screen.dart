import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/products_bloc.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          return switch (state.status) {
            ProductsStatus.initial || ProductsStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            ProductsStatus.failure => _Error(
              message: state.errorMessage ?? 'Something went wrong',
              onRetry: () => context.read<ProductsBloc>().add(
                const ProductsLoadRequested(),
              ),
            ),
            ProductsStatus.success => RefreshIndicator(
              onRefresh: () async {
                context.read<ProductsBloc>().add(const ProductsLoadRequested());
              },
              child: ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: state.products.length,
                separatorBuilder: (_, _) => const Divider(),
                itemBuilder: (_, i) {
                  final p = state.products[i];
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: p.thumbnail,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(p.title),
                    subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
                  );
                },
              ),
            ),
          };
        },
      ),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48),
          const SizedBox(height: 8),
          Text(message),
          const SizedBox(height: 16),
          FilledButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

import '../../domain/entities/product.dart';

/// Wire-format DTO. We keep it separate from the entity so changes in
/// the API don't ripple into the domain layer.
class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'] as String,
      description: json['description'] as String,
    );
  }

  final int id;
  final String title;
  final double price;
  final String thumbnail;
  final String description;

  Product toEntity() => Product(
    id: id,
    title: title,
    price: price,
    thumbnail: thumbnail,
    description: description,
  );
}

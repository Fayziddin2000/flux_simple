import 'package:equatable/equatable.dart';

/// Domain object — pure Dart, no JSON, no Flutter, no HTTP.
class Product extends Equatable {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.description,
  });

  final int id;
  final String title;
  final double price;
  final String thumbnail;
  final String description;

  @override
  List<Object?> get props => [id, title, price, thumbnail, description];
}

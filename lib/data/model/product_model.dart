import '../../domain/entity/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.image,
    required super.price,
    required super.weight,
    required super.quantity,
    required super.description,
    required super.benefits,
    required super.tags,
  });

  factory ProductModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductModel(
      id: json['id'] as int,
      name: json['name'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
      weight: json['weight'] as String,
      quantity: json['quantity'] as int,
      description: json['description'] as String? ?? '',
      benefits: List<String>.from(
        json['benefits'] ?? [],
      ),
      tags: List<String>.from(
        json['tags'] ?? [],
      ),
    );
  }
}

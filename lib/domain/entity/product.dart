import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final String image;
  final double price;
  final String weight;
  final int quantity;
  final String description;
  final List<String> benefits;
  final List<String> tags;

  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.weight,
    required this.quantity,
    required this.description,
    required this.benefits,
    required this.tags,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        image,
        price,
        weight,
        quantity,
        description,
        benefits,
        tags,
      ];
}

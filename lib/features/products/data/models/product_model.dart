import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.price,
    required super.discountPercentage,
    required super.rating,
    required super.stock,
    required super.brand,
    required super.thumbnail,
    required super.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: (json['id'] as num?)?.toInt() ?? 0,
    title: json['title']?.toString() ?? 'Untitled product',
    description: json['description']?.toString() ?? '',
    category: json['category']?.toString() ?? '',
    price: (json['price'] as num?)?.toDouble() ?? 0,
    discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
    rating: (json['rating'] as num?)?.toDouble() ?? 0,
    stock: (json['stock'] as num?)?.toInt() ?? 0,
    brand: json['brand']?.toString() ?? 'Everyday Goods',
    thumbnail: json['thumbnail']?.toString() ?? '',
    images: (json['images'] as List<dynamic>? ?? const [])
        .map((image) => image.toString())
        .toList(),
  );

  factory ProductModel.fromEntity(Product product) => ProductModel(
    id: product.id,
    title: product.title,
    description: product.description,
    category: product.category,
    price: product.price,
    discountPercentage: product.discountPercentage,
    rating: product.rating,
    stock: product.stock,
    brand: product.brand,
    thumbnail: product.thumbnail,
    images: product.images,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'category': category,
    'price': price,
    'discountPercentage': discountPercentage,
    'rating': rating,
    'stock': stock,
    'brand': brand,
    'thumbnail': thumbnail,
    'images': images,
  };
}

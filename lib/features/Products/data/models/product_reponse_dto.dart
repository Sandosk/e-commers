import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';

class ProductsResponseDto {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  Rating? rating;

  ProductsResponseDto({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    this.rating,
  });

  ProductsResponseDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = json['price']?.toDouble();
    description = json['description'];
    category = json['category'];
    image = json['image'];
    rating = json['rating'] != null ? Rating.fromJson(json['rating']) : null;
  }
  ProductsResponseEntity toEntity() {
    return ProductsResponseEntity(
      id: id ?? 0,
      title: title ?? '',
      price: price ?? 0.0,
      description: description ?? '',
      category: category ?? '',
      image: image ?? '',
      rating: Rating().toEntity(),
    );
  }
}

class Rating {
  double? rate;
  int? count;

  Rating({this.rate, this.count});

  Rating.fromJson(Map<String, dynamic> json) {
    rate = json['rate']?.toDouble();
    count = json['count'];
  }

  // to entity
  RatingEntity toEntity() {
    return RatingEntity(rate: rate ?? 0.0, count: count ?? 0);
  }
}

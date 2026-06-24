class ProductsResponseEntity {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  RatingEntity rating;

  ProductsResponseEntity({
    this.id = 0,
    this.title = '',
    this.price = 0.0,
    this.description = '',
    this.category = '',
    this.image = '',
    this.rating = const RatingEntity(),
  });
}

class RatingEntity {
  final double rate;
  final int count;

  const RatingEntity({this.rate = 0.0, this.count = 0});
}

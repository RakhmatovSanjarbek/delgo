class RestaurantModel {
  final int id;
  final String name;
  final int categoryId;
  final String logoUrl;
  final double rating;
  final String deliveryTime;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.logoUrl,
    required this.rating,
    required this.deliveryTime,
  });
}

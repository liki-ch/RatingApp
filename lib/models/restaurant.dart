import 'dish.dart';

/// Model class for a restaurant
class Restaurant {
  final String id;
  final String name;
  final String location;
  final double averageRating;
  final String imageUrl;
  final String description;
  final List<Dish> dishes;
  final bool isFavorite;

  Restaurant({
    required this.id,
    required this.name,
    required this.location,
    required this.averageRating,
    required this.imageUrl,
    required this.description,
    required this.dishes,
    this.isFavorite = false,
  });

  /// Create a copy of this restaurant with some fields replaced
  Restaurant copyWith({
    String? id,
    String? name,
    String? location,
    double? averageRating,
    String? imageUrl,
    String? description,
    List<Dish>? dishes,
    bool? isFavorite,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      averageRating: averageRating ?? this.averageRating,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      dishes: dishes ?? this.dishes,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

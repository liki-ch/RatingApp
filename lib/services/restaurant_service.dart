import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../models/dish.dart';
import '../models/review.dart';
import '../core/constants/app_constants.dart';

/// Service for managing restaurant data and favorites
class RestaurantService {
  static final RestaurantService _instance = RestaurantService._internal();
  factory RestaurantService() => _instance;
  RestaurantService._internal();

  // Private list to store the current state of restaurants
  List<Restaurant> _restaurants = [];
  
  // Store reviews for restaurants and dishes
  final List<Review> _reviews = [];
  
  // Callbacks for notifying screens of changes
  final List<VoidCallback> _listeners = [];

  /// Get all restaurants
  List<Restaurant> get restaurants => List.unmodifiable(_restaurants);

  /// Get only favorite restaurants
  List<Restaurant> get favoriteRestaurants => 
      _restaurants.where((r) => r.isFavorite).toList();

  /// Initialize the service with dummy data
  void initialize() {
    _restaurants = AppConstants.dummyRestaurants.map((r) => r.copyWith()).toList();
  }

  /// Add a listener to be notified of changes
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  /// Remove a listener
  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  /// Notify all listeners of changes
  void _notifyListeners() {
    for (final listener in _listeners) {
      listener();
    }
  }

  /// Toggle favorite status of a restaurant
  void toggleFavorite(String restaurantId) {
    final index = _restaurants.indexWhere((r) => r.id == restaurantId);
    if (index != -1) {
      _restaurants[index] = _restaurants[index].copyWith(
        isFavorite: !_restaurants[index].isFavorite,
      );
      _notifyListeners();
    }
  }

  /// Get a restaurant by ID
  Restaurant? getRestaurantById(String id) {
    try {
      return _restaurants.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Update restaurant rating
  void updateRestaurantRating(String restaurantId, double newRating) {
    final index = _restaurants.indexWhere((r) => r.id == restaurantId);
    if (index != -1) {
      _restaurants[index] = _restaurants[index].copyWith(
        averageRating: newRating,
      );
      _notifyListeners();
    }
  }

  /// Update dish rating
  void updateDishRating(String restaurantId, String dishId, double newRating) {
    final restaurantIndex = _restaurants.indexWhere((r) => r.id == restaurantId);
    if (restaurantIndex != -1) {
      final restaurant = _restaurants[restaurantIndex];
      final dishIndex = restaurant.dishes.indexWhere((d) => d.id == dishId);
      
      if (dishIndex != -1) {
        // Create updated dishes list with proper typing
        final updatedDishes = <Dish>[];
        for (int i = 0; i < restaurant.dishes.length; i++) {
          if (i == dishIndex) {
            updatedDishes.add(restaurant.dishes[i].copyWith(rating: newRating));
          } else {
            updatedDishes.add(restaurant.dishes[i]);
          }
        }
        
        // Update the restaurant with new dishes
        _restaurants[restaurantIndex] = restaurant.copyWith(dishes: updatedDishes);
        _notifyListeners();
      }
    }
  }

  /// Clear all favorites
  void clearAllFavorites() {
    for (int i = 0; i < _restaurants.length; i++) {
      if (_restaurants[i].isFavorite) {
        _restaurants[i] = _restaurants[i].copyWith(isFavorite: false);
      }
    }
    _notifyListeners();
  }

  /// Filter restaurants by search query
  List<Restaurant> filterRestaurants(String query) {
    if (query.isEmpty) {
      return restaurants;
    }
    return _restaurants
        .where((restaurant) =>
            restaurant.name.toLowerCase().contains(query.toLowerCase()) ||
            restaurant.location.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Sort restaurants by criteria
  List<Restaurant> sortRestaurants(List<Restaurant> restaurants, String sortBy) {
    final sortedList = List<Restaurant>.from(restaurants);
    
    switch (sortBy) {
      case 'rating':
        sortedList.sort((a, b) => b.averageRating.compareTo(a.averageRating));
        break;
      case 'name':
        sortedList.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'location':
        sortedList.sort((a, b) => a.location.compareTo(b.location));
        break;
    }
    
    return sortedList;
  }

  /// Add a review for a restaurant
  void addRestaurantReview({
    required String restaurantId,
    required String userId,
    required String userName,
    required double rating,
    String? comment,
    List<String> photoUrls = const [],
    String? userAvatarUrl,
  }) {
    final review = Review(
      id: 'review_${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      userName: userName,
      userAvatarUrl: userAvatarUrl,
      rating: rating,
      comment: comment,
      photoUrls: photoUrls,
      createdAt: DateTime.now(),
      reviewType: 'restaurant',
      targetId: restaurantId,
    );
    
    _reviews.add(review);
    _notifyListeners();
  }

  /// Add a review for a dish
  void addDishReview({
    required String dishId,
    required String restaurantId,
    required String userId,
    required String userName,
    required double rating,
    String? comment,
    List<String> photoUrls = const [],
    String? userAvatarUrl,
  }) {
    final review = Review(
      id: 'review_${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      userName: userName,
      userAvatarUrl: userAvatarUrl,
      rating: rating,
      comment: comment,
      photoUrls: photoUrls,
      createdAt: DateTime.now(),
      reviewType: 'dish',
      targetId: dishId,
    );
    
    _reviews.add(review);
    
    // Also update the dish rating
    updateDishRating(restaurantId, dishId, rating);
  }

  /// Get reviews for a restaurant
  List<Review> getRestaurantReviews(String restaurantId) {
    return _reviews
        .where((review) => review.reviewType == 'restaurant' && review.targetId == restaurantId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Get reviews for a dish
  List<Review> getDishReviews(String dishId) {
    return _reviews
        .where((review) => review.reviewType == 'dish' && review.targetId == dishId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Get all reviews by a user
  List<Review> getUserReviews(String userId) {
    return _reviews
        .where((review) => review.userId == userId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

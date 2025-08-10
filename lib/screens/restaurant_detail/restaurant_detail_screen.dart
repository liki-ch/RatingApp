import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../services/restaurant_service.dart';
import '../../services/user_service.dart';
import '../../widgets/rating_stars.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/dish_card.dart';

/// Screen showing detailed information about a restaurant
class RestaurantDetailScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  final RestaurantService _restaurantService = RestaurantService();
  late Restaurant _restaurant;

  @override
  void initState() {
    super.initState();
    _restaurant = widget.restaurant;
    _restaurantService.addListener(_onRestaurantsChanged);
  }

  @override
  void dispose() {
    _restaurantService.removeListener(_onRestaurantsChanged);
    super.dispose();
  }

  void _onRestaurantsChanged() {
    final updatedRestaurant = _restaurantService.getRestaurantById(_restaurant.id);
    if (updatedRestaurant != null) {
      setState(() {
        _restaurant = updatedRestaurant;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Restaurant Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppTheme.primaryColor,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _restaurant.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _restaurant.isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: _toggleFavorite,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    _restaurant.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppTheme.dividerColor,
                        child: const Icon(
                          Icons.restaurant,
                          size: 80,
                          color: AppTheme.textSecondary,
                        ),
                      );
                    },
                  ),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Restaurant Information
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Restaurant Name
                  Text(
                    _restaurant.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          _restaurant.location,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Rating and Rate Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RatingDisplay(
                        rating: _restaurant.averageRating,
                        starSize: 20,
                        textSize: 16,
                      ),
                      ElevatedButton.icon(
                        onPressed: _showRestaurantRatingDialog,
                        icon: const Icon(Icons.star_border, size: 18),
                        label: const Text('Rate Restaurant'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Description
                  Text(
                    'About',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _restaurant.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  // Menu Section Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Menu (${_restaurant.dishes.length} items)',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: _showMenuFilterDialog,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.filter_list, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              'Filter',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Dishes List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final dish = _restaurant.dishes[index];
                return DishCard(
                  dish: dish,
                  restaurantId: _restaurant.id,
                  onRate: () => _showDishRatingDialog(dish),
                );
              },
              childCount: _restaurant.dishes.length,
            ),
          ),
          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 16),
          ),
        ],
      ),
    );
  }

  void _toggleFavorite() {
    _restaurantService.toggleFavorite(_restaurant.id);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _restaurant.isFavorite 
              ? 'Added to favorites!' 
              : 'Removed from favorites!',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showRestaurantRatingDialog() {
    double tempRating = _restaurant.averageRating;
    final TextEditingController commentController = TextEditingController();
    List<String> selectedPhotos = [];
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Rate ${_restaurant.name}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How would you rate your overall experience?',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                InteractiveRating(
                  initialRating: tempRating,
                  onRatingChanged: (rating) {
                    tempRating = rating;
                  },
                  label: 'Your Rating:',
                ),
                const SizedBox(height: 20),
                Text(
                  'Share your experience (optional):',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: commentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Tell others about your experience at ${_restaurant.name}...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Icons.add_a_photo,
                      size: 20,
                      color: AppTheme.primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Add photos (optional):',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        // Simulate photo selection
                        setState(() {
                          selectedPhotos.add('photo_${selectedPhotos.length + 1}.jpg');
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Photo added! (Demo mode)'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.camera_alt, size: 18),
                      label: const Text('Camera'),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        // Simulate photo selection
                        setState(() {
                          selectedPhotos.add('gallery_${selectedPhotos.length + 1}.jpg');
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Photo added! (Demo mode)'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.photo_library, size: 18),
                      label: const Text('Gallery'),
                    ),
                  ],
                ),
                if (selectedPhotos.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: selectedPhotos.map((photo) => Chip(
                      label: Text(photo),
                      deleteIcon: const Icon(Icons.close, size: 18),
                      onDeleted: () {
                        setState(() {
                          selectedPhotos.remove(photo);
                        });
                      },
                    )).toList(),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                commentController.dispose();
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Submit the review using the restaurant service
                final comment = commentController.text.trim();
                
                _restaurantService.addRestaurantReview(
                  restaurantId: _restaurant.id,
                  userId: 'current_user_id', // In a real app, get from UserService
                  userName: 'Current User', // In a real app, get from UserService
                  rating: tempRating,
                  comment: comment.isNotEmpty ? comment : null,
                  photoUrls: selectedPhotos,
                );
                
                Navigator.of(context).pop();
                
                String message = 'Thank you for rating ${_restaurant.name}!';
                if (comment.isNotEmpty) {
                  message += '\nYour review has been submitted.';
                }
                if (selectedPhotos.isNotEmpty) {
                  message += '\n${selectedPhotos.length} photo(s) uploaded.';
                }
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    duration: const Duration(seconds: 3),
                  ),
                );
                commentController.dispose();
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDishRatingDialog(dish) {
    double tempRating = dish.rating;
    final TextEditingController commentController = TextEditingController();
    List<String> selectedPhotos = [];
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Rate ${dish.name}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How would you rate this dish?',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                InteractiveRating(
                  initialRating: tempRating,
                  onRatingChanged: (rating) {
                    tempRating = rating;
                  },
                  label: 'Your Rating:',
                ),
                const SizedBox(height: 20),
                Text(
                  'Share your thoughts (optional):',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: commentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'How was the taste, presentation, portion size?',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Icons.add_a_photo,
                      size: 20,
                      color: AppTheme.primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Add photos (optional):',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        // Simulate photo selection
                        setState(() {
                          selectedPhotos.add('dish_photo_${selectedPhotos.length + 1}.jpg');
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Photo added! (Demo mode)'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.camera_alt, size: 18),
                      label: const Text('Camera'),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        // Simulate photo selection
                        setState(() {
                          selectedPhotos.add('dish_gallery_${selectedPhotos.length + 1}.jpg');
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Photo added! (Demo mode)'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.photo_library, size: 18),
                      label: const Text('Gallery'),
                    ),
                  ],
                ),
                if (selectedPhotos.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: selectedPhotos.map((photo) => Chip(
                      label: Text(photo),
                      deleteIcon: const Icon(Icons.close, size: 18),
                      onDeleted: () {
                        setState(() {
                          selectedPhotos.remove(photo);
                        });
                      },
                    )).toList(),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                commentController.dispose();
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Submit the dish review using the restaurant service
                final comment = commentController.text.trim();
                
                _restaurantService.addDishReview(
                  dishId: dish.id,
                  restaurantId: _restaurant.id,
                  userId: 'current_user_id', // In a real app, get from UserService
                  userName: 'Current User', // In a real app, get from UserService
                  rating: tempRating,
                  comment: comment.isNotEmpty ? comment : null,
                  photoUrls: selectedPhotos,
                );
                
                Navigator.of(context).pop();
                
                String message = 'Thank you for rating ${dish.name}!';
                if (comment.isNotEmpty) {
                  message += '\nYour review has been submitted.';
                }
                if (selectedPhotos.isNotEmpty) {
                  message += '\n${selectedPhotos.length} photo(s) uploaded.';
                }
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    duration: const Duration(seconds: 3),
                  ),
                );
                commentController.dispose();
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showMenuFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Menu'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Filter options will be available in future updates.'),
            const SizedBox(height: 16),
            Text(
              'Categories: ${_restaurant.dishes.map((d) => d.category).toSet().join(', ')}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

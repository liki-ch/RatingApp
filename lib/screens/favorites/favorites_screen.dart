import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../services/restaurant_service.dart';
import '../../core/theme/app_theme.dart';
import '../home/widgets/restaurant_card.dart';

/// Screen displaying user's favorite restaurants
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final RestaurantService _restaurantService = RestaurantService();
  List<Restaurant> _favoriteRestaurants = [];

  @override
  void initState() {
    super.initState();
    _restaurantService.addListener(_onRestaurantsChanged);
    _loadFavorites();
  }

  @override
  void dispose() {
    _restaurantService.removeListener(_onRestaurantsChanged);
    super.dispose();
  }

  void _onRestaurantsChanged() {
    setState(() {
      _favoriteRestaurants = _restaurantService.favoriteRestaurants;
    });
  }

  void _loadFavorites() {
    setState(() {
      _favoriteRestaurants = _restaurantService.favoriteRestaurants;
    });
  }

  void _toggleFavorite(String restaurantId) {
    _restaurantService.toggleFavorite(restaurantId);

    final restaurant = _restaurantService.getRestaurantById(restaurantId);
    if (restaurant != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            restaurant.isFavorite
                ? 'Added ${restaurant.name} to favorites!'
                : 'Removed ${restaurant.name} from favorites!',
          ),
          duration: const Duration(seconds: 2),
          action: restaurant.isFavorite
              ? null
              : SnackBarAction(
                  label: 'Undo',
                  onPressed: () => _restaurantService.toggleFavorite(restaurantId),
                ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: _favoriteRestaurants.isEmpty ? _buildEmptyState() : _buildFavoritesList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: AppTheme.textSecondary.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Favorites Yet',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: Text(
              'Start exploring restaurants and add your favorites by tapping the heart icon!',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to home tab (would be handled by parent widget)
              // DefaultTabController.of(context).animateTo(0);
            },
            icon: const Icon(Icons.explore),
            label: const Text('Explore Restaurants'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList() {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                Icons.favorite,
                color: Colors.red,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                '${_favoriteRestaurants.length} Favorite Restaurant${_favoriteRestaurants.length == 1 ? '' : 's'}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              if (_favoriteRestaurants.isNotEmpty)
                TextButton(
                  onPressed: _showClearAllDialog,
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Favorites List
        Expanded(
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            color: AppTheme.primaryColor,
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: _favoriteRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = _favoriteRestaurants[index];
                return RestaurantCard(
                  restaurant: restaurant,
                  onFavoriteToggle: () => _toggleFavorite(restaurant.id),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    _loadFavorites();
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Favorites'),
        content: Text(
          'Are you sure you want to remove all ${_favoriteRestaurants.length} restaurants from your favorites?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _clearAllFavorites();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  void _clearAllFavorites() {
    _restaurantService.clearAllFavorites();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All favorites cleared!'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

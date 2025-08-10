import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../services/restaurant_service.dart';
import '../../widgets/search_bar.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/restaurant_card.dart';

/// Home screen displaying list of restaurants
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RestaurantService _restaurantService = RestaurantService();
  List<Restaurant> _restaurants = [];
  List<Restaurant> _filteredRestaurants = [];
  String _searchQuery = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _restaurantService.addListener(_onRestaurantsChanged);
    _loadRestaurants();
  }

  @override
  void dispose() {
    _restaurantService.removeListener(_onRestaurantsChanged);
    super.dispose();
  }

  void _onRestaurantsChanged() {
    setState(() {
      _restaurants = _restaurantService.restaurants;
      _filterRestaurants(_searchQuery);
    });
  }

  void _loadRestaurants() {
    // Simulate loading delay
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _restaurants = _restaurantService.restaurants;
        _filteredRestaurants = _restaurants;
        _isLoading = false;
      });
    });
  }

  void _filterRestaurants(String query) {
    setState(() {
      _searchQuery = query;
      _filteredRestaurants = _restaurantService.filterRestaurants(query);
    });
  }

  void _toggleFavorite(String restaurantId) {
    _restaurantService.toggleFavorite(restaurantId);
    
    // Show snackbar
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
      body: _isLoading ? _buildLoadingState() : _buildContent(),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppTheme.primaryColor),
          SizedBox(height: 16),
          Text(
            'Loading restaurants...',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        // Search Bar
        CustomSearchBar(
          hintText: 'Search restaurants...',
          onChanged: _filterRestaurants,
          padding: const EdgeInsets.all(16),
        ),
        
        // Filter and Sort Options
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                '${_filteredRestaurants.length} restaurants found',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _showSortDialog,
                icon: const Icon(Icons.sort, size: 18),
                label: const Text('Sort'),
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
        ),

        // Restaurants List
        Expanded(
          child: _filteredRestaurants.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh: _onRefresh,
                  color: AppTheme.primaryColor,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: _filteredRestaurants.length,
                    itemBuilder: (context, index) {
                      final restaurant = _filteredRestaurants[index];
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _searchQuery.isEmpty ? Icons.restaurant : Icons.search_off,
            size: 64,
            color: AppTheme.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            _searchQuery.isEmpty
                ? 'No restaurants available'
                : 'No restaurants found for "$_searchQuery"',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isEmpty
                ? 'Check back later for new restaurants!'
                : 'Try searching with different keywords',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          if (_searchQuery.isNotEmpty) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _filterRestaurants(''),
              child: const Text('Clear Search'),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _onRefresh() async {
    // Simulate refresh
    await Future.delayed(const Duration(seconds: 1));
    _loadRestaurants();
  }

  void _showSortDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sort Restaurants'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text('Highest Rated'),
              onTap: () {
                Navigator.of(context).pop();
                _sortRestaurants('rating');
              },
            ),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Alphabetical'),
              onTap: () {
                Navigator.of(context).pop();
                _sortRestaurants('name');
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Location'),
              onTap: () {
                Navigator.of(context).pop();
                _sortRestaurants('location');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _sortRestaurants(String sortBy) {
    setState(() {
      _filteredRestaurants = _restaurantService.sortRestaurants(_filteredRestaurants, sortBy);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sorted by ${sortBy == 'rating' ? 'highest rated' : sortBy}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

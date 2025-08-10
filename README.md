# Sri Lankan Restaurant Rating App

A Flutter mobile application for rating Sri Lankan restaurants and dishes. This app allows users to browse authentic Sri Lankan restaurants, view detailed information about traditional dishes, rate both restaurants and individual dishes, and manage their favorites.

## Features

### Core Features
- **Restaurant Browsing**: View a list of Sri Lankan restaurants with names, locations, average ratings, and images
- **Restaurant Details**: Detailed view showing restaurant information and traditional menu items
- **Dish Rating**: Rate individual Sri Lankan dishes using an interactive star rating system
- **Restaurant Rating**: Rate overall restaurant experience
- **Search Functionality**: Search restaurants by name or location across Sri Lanka
- **Favorites Management**: Add/remove restaurants from favorites
- **Responsive Design**: Works across different screen sizes

### Navigation
- **Bottom Navigation Bar** with three tabs:
  - **Home**: Browse and search Sri Lankan restaurants
  - **Favorites**: View saved favorite restaurants
  - **Profile**: User profile and settings

## Sri Lankan Restaurant Collection

The app features authentic Sri Lankan restaurants from major cities:

### Featured Restaurants
1. **Colombo Heritage Curry House** - Fort, Colombo
   - Traditional curry house with 50+ years of heritage
   - Specialties: Kottu Roti (Rs. 850), Rice & Curry (Rs. 750)

2. **Kandy Spice Garden** - Peradeniya, Kandy
   - Hill country restaurant with garden-fresh ingredients
   - Specialties: Lamprais (Rs. 950), String Hoppers (Rs. 650)

3. **Galle Fort Seafood** - Galle Fort, Galle
   - Coastal seafood in historic Galle Fort
   - Specialties: Fish Ambul Thiyal (Rs. 1,200), Crab Curry (Rs. 1,800)

4. **Jaffna Tamil Kitchen** - Jaffna, Northern Province
   - Authentic Northern Sri Lankan Tamil cuisine
   - Specialties: Jaffna Crab Curry (Rs. 1,650), Mutton Curry (Rs. 1,350)

5. **Nuwara Eliya Hill Country Cafe** - Nuwara Eliya, Central Province
   - Tea plantation cafe with traditional breakfast
   - Specialties: Hoppers with Lunu Miris (Rs. 450), Watalappan (Rs. 350)

### Traditional Sri Lankan Dishes
- **Kottu Roti**: Stir-fried chopped roti with vegetables and meat
- **Rice & Curry**: Traditional meal with multiple curry dishes
- **Lamprais**: Dutch Burgher specialty wrapped in banana leaf
- **String Hoppers**: Rice noodle nets with spicy curry
- **Fish Ambul Thiyal**: Sour fish curry with goraka
- **Hoppers**: Bowl-shaped pancakes with lunu miris
- **Watalappan**: Traditional coconut and jaggery dessert

### Currency
All prices are displayed in Sri Lankan Rupees (Rs.) ranging from Rs. 350 to Rs. 1,800 App

A Flutter mobile application for rating restaurants and dishes. This app allows users to browse restaurants, view detailed information about dishes, rate both restaurants and individual dishes, and manage their favorites.

## Features

### Core Features
- **Restaurant Browsing**: View a list of restaurants with names, locations, average ratings, and images
- **Restaurant Details**: Detailed view showing restaurant information and menu items
- **Dish Rating**: Rate individual dishes using an interactive star rating system
- **Restaurant Rating**: Rate overall restaurant experience
- **Search Functionality**: Search restaurants by name or location
- **Favorites Management**: Add/remove restaurants from favorites
- **Responsive Design**: Works across different screen sizes

### Navigation
- **Bottom Navigation Bar** with three tabs:
  - **Home**: Browse and search restaurants
  - **Favorites**: View saved favorite restaurants
  - **Profile**: User profile and settings

## Project Structure

```
lib/
├── main.dart                          # App entry point and main navigation
├── core/
│   ├── theme/
│   │   └── app_theme.dart            # App colors, typography, and styling
│   └── constants/
│       └── app_constants.dart        # Static constants and dummy data
├── models/
│   ├── restaurant.dart               # Restaurant data model
│   └── dish.dart                     # Dish data model
├── screens/
│   ├── home/
│   │   ├── home_screen.dart          # Home screen with restaurant list
│   │   └── widgets/
│   │       └── restaurant_card.dart  # Restaurant card component
│   ├── restaurant_detail/
│   │   ├── restaurant_detail_screen.dart # Restaurant detail view
│   │   └── widgets/
│   │       └── dish_card.dart        # Dish card component
│   ├── favorites/
│   │   └── favorites_screen.dart     # Favorites management screen
│   └── profile/
│       └── profile_screen.dart       # User profile and settings
├── widgets/
│   ├── rating_stars.dart             # Reusable star rating components
│   └── search_bar.dart               # Custom search bar widget
└── assets/
    └── images/                       # Sample restaurant & dish images
```

## Dependencies

- **flutter**: Core Flutter framework
- **flutter_rating_bar**: Interactive star rating widgets
- **cupertino_icons**: iOS-style icons

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio or VS Code with Flutter extensions
- Android/iOS device or emulator

### Installation

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the app**
   ```bash
   flutter run
   ```

## Usage

### Home Screen
- Browse the list of restaurants
- Use the search bar to filter by name or location
- Sort restaurants by rating, name, or location
- Tap the heart icon to add/remove favorites
- Tap any restaurant card to view details

### Restaurant Detail
- View restaurant information and description
- Browse the menu of dishes
- Rate the restaurant using the star rating
- Tap on dishes to see detailed information
- Rate individual dishes

### Favorites
- View all favorite restaurants
- Remove favorites by tapping the heart icon
- Clear all favorites with confirmation dialog

### Profile
- View user statistics (avg rating, reviews, favorites)
- Access settings and preferences
- View app information

## Key Features Implemented

✅ **Restaurant Browsing**: Complete list view with search and filtering
✅ **Star Rating System**: Interactive rating widgets using flutter_rating_bar
✅ **Navigation**: Bottom navigation with Home, Favorites, Profile tabs
✅ **Responsive Design**: Material Design 3 with custom theming
✅ **Search Functionality**: Real-time search with clear button
✅ **Favorites Management**: Add/remove with persistence across screens
✅ **Detailed Views**: Restaurant details with expandable dish information
✅ **Mock Data**: Complete dummy data with restaurants and dishes
✅ **Error Handling**: Graceful image loading failures
✅ **Loading States**: Progress indicators and skeleton screens
✅ **Empty States**: Helpful messages and call-to-action buttons

## Technical Implementation

### Models
- **Restaurant**: Contains id, name, location, rating, image, description, dishes, and favorite status
- **Dish**: Contains id, name, description, price, rating, image, category, and ingredients

### Custom Widgets
- **RatingStars**: Displays star ratings (read-only and interactive)
- **RestaurantCard**: Restaurant list item with image, info, and favorite toggle
- **DishCard**: Dish list item with details and rating option
- **CustomSearchBar**: Reusable search input with clear functionality

### Screens
- **HomeScreen**: Lists restaurants with search and sort functionality
- **RestaurantDetailScreen**: Shows restaurant details and menu with scrollable view
- **FavoritesScreen**: Manages favorite restaurants with empty state
- **ProfileScreen**: User information and app settings

This Flutter app demonstrates modern mobile app development practices with clean architecture, reusable components, and great user experience.

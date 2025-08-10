import '../../models/restaurant.dart';
import '../../models/dish.dart';

/// Static constants and dummy data for the app
class AppConstants {
  // Asset paths
  static const String imagesPath = 'assets/images/';
  
  // Default image URLs (using placeholder service)
  static const String defaultRestaurantImage = 'https://via.placeholder.com/300x200/FF6B35/FFFFFF?text=Restaurant';
  static const String defaultDishImage = 'https://via.placeholder.com/200x150/2196F3/FFFFFF?text=Dish';
  
  // Sri Lankan restaurant images
  static const String colomboRestaurantImage = 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=300&h=200&fit=crop';
  static const String kandyRestaurantImage = 'https://images.unsplash.com/photo-1559339352-11d035aa65de?w=300&h=200&fit=crop';
  static const String galleRestaurantImage = 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=300&h=200&fit=crop';
  static const String jaffnaRestaurantImage = 'https://images.unsplash.com/photo-1552566626-52f8b828add9?w=300&h=200&fit=crop';
  static const String nuwaraEliyaRestaurantImage = 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=300&h=200&fit=crop';
  
  // Sri Lankan dish images
  static const String kottuImage = 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=200&h=150&fit=crop';
  static const String riceCurryImage = 'https://images.unsplash.com/photo-1574653598710-0d5adf2d2b8e?w=200&h=150&fit=crop';
  static const String lampraisImage = 'https://images.unsplash.com/photo-1596797038530-2c107229654b?w=200&h=150&fit=crop';
  static const String stringHoppersImage = 'https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=200&h=150&fit=crop';
  static const String fishCurryImage = 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=200&h=150&fit=crop';
  static const String crabCurryImage = 'https://images.unsplash.com/photo-1595777216528-85aa59a42998?w=200&h=150&fit=crop';
  static const String jaffnaCrabImage = 'https://images.unsplash.com/photo-1595777216528-85aa59a42998?w=200&h=150&fit=crop';
  static const String muttonCurryImage = 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=200&h=150&fit=crop';
  static const String hoppersImage = 'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=200&h=150&fit=crop';
  static const String watalappanImage = 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=200&h=150&fit=crop';

  /// Dummy data for restaurants
  static List<Restaurant> get dummyRestaurants => [
    Restaurant(
      id: '1',
      name: 'Colombo Heritage Curry House',
      location: 'Fort, Colombo',
      averageRating: 4.5,
      imageUrl: colomboRestaurantImage,
      description: 'Authentic Sri Lankan curry house serving traditional recipes from Colombo families for over 50 years.',
      dishes: [
        Dish(
          id: '1',
          name: 'Kottu Roti',
          description: 'Sri Lankan stir-fried chopped roti with vegetables, egg, and your choice of meat',
          price: 850.00,
          rating: 4.7,
          imageUrl: kottuImage,
          category: 'Main Course',
          ingredients: ['Roti', 'Eggs', 'Cabbage', 'Carrots', 'Onions', 'Chicken'],
        ),
        Dish(
          id: '2',
          name: 'Rice & Curry',
          description: 'Traditional Sri Lankan meal with rice and multiple curry dishes',
          price: 750.00,
          rating: 4.6,
          imageUrl: riceCurryImage,
          category: 'Traditional',
          ingredients: ['Basmati Rice', 'Fish Curry', 'Dhal', 'Vegetable Curry', 'Papadam'],
        ),
      ],
    ),
    Restaurant(
      id: '2',
      name: 'Kandy Spice Garden',
      location: 'Peradeniya, Kandy',
      averageRating: 4.8,
      imageUrl: kandyRestaurantImage,
      description: 'Traditional Sri Lankan restaurant nestled in the hills of Kandy, serving authentic spiced dishes with fresh ingredients from local gardens.',
      dishes: [
        Dish(
          id: '3',
          name: 'Lamprais',
          description: 'Dutch Burgher dish with rice, curry, and accompaniments wrapped in banana leaf',
          price: 950.00,
          rating: 4.8,
          imageUrl: lampraisImage,
          category: 'Specialty',
          ingredients: ['Rice', 'Beef Curry', 'Eggplant', 'Banana Leaf', 'Seeni Sambol'],
        ),
        Dish(
          id: '4',
          name: 'String Hoppers with Curry',
          description: 'Steamed rice noodle nets served with spicy chicken curry and coconut sambol',
          price: 650.00,
          rating: 4.9,
          imageUrl: stringHoppersImage,
          category: 'Breakfast',
          ingredients: ['String Hoppers', 'Chicken Curry', 'Coconut Sambol', 'Chili Paste', 'Onions'],
        ),
      ],
    ),
    Restaurant(
      id: '3',
      name: 'Galle Fort Seafood',
      location: 'Galle Fort, Galle',
      averageRating: 4.3,
      imageUrl: galleRestaurantImage,
      description: 'Fresh seafood restaurant located in the historic Galle Fort, serving the finest catch from the southern coast.',
      dishes: [
        Dish(
          id: '5',
          name: 'Fish Ambul Thiyal',
          description: 'Sour fish curry with goraka (garcinia) - a traditional southern Sri Lankan delicacy',
          price: 1200.00,
          rating: 4.5,
          imageUrl: fishCurryImage,
          category: 'Seafood',
          ingredients: ['Tuna', 'Goraka', 'Curry Leaves', 'Pandan', 'Black Pepper'],
        ),
        Dish(
          id: '6',
          name: 'Crab Curry',
          description: 'Mud crab cooked in rich coconut milk curry with Sri Lankan spices',
          price: 1800.00,
          rating: 4.4,
          imageUrl: crabCurryImage,
          category: 'Seafood',
          ingredients: ['Mud Crab', 'Coconut Milk', 'Curry Powder', 'Lemongrass', 'Chili'],
        ),
      ],
    ),
    Restaurant(
      id: '4',
      name: 'Jaffna Tamil Kitchen',
      location: 'Jaffna, Northern Province',
      averageRating: 4.2,
      imageUrl: jaffnaRestaurantImage,
      description: 'Authentic Jaffna Tamil cuisine featuring unique northern flavors and traditional cooking methods passed down through generations.',
      dishes: [
        Dish(
          id: '7',
          name: 'Jaffna Crab Curry',
          description: 'Spicy Jaffna-style crab curry with roasted curry powder and coconut',
          price: 1650.00,
          rating: 4.3,
          imageUrl: jaffnaCrabImage,
          category: 'Seafood',
          ingredients: ['Crab', 'Roasted Curry Powder', 'Coconut', 'Tamarind', 'Fenugreek'],
        ),
        Dish(
          id: '8',
          name: 'Mutton Curry (Jaffna Style)',
          description: 'Tender mutton cooked in traditional Jaffna spices with drumstick leaves',
          price: 1350.00,
          rating: 4.1,
          imageUrl: muttonCurryImage,
          category: 'Meat',
          ingredients: ['Mutton', 'Drumstick Leaves', 'Jaffna Curry Powder', 'Coconut', 'Onions'],
        ),
      ],
    ),
    Restaurant(
      id: '5',
      name: 'Nuwara Eliya Hill Country Cafe',
      location: 'Nuwara Eliya, Central Province',
      averageRating: 4.6,
      imageUrl: nuwaraEliyaRestaurantImage,
      description: 'Cozy hill country cafe serving Sri Lankan breakfast and tea-time treats with stunning views of tea plantations.',
      dishes: [
        Dish(
          id: '9',
          name: 'Hoppers with Lunu Miris',
          description: 'Bowl-shaped pancakes made from fermented rice flour served with spicy onion relish',
          price: 450.00,
          rating: 4.7,
          imageUrl: hoppersImage,
          category: 'Breakfast',
          ingredients: ['Rice Flour', 'Coconut Milk', 'Lunu Miris', 'Red Onions', 'Chili'],
        ),
        Dish(
          id: '10',
          name: 'Watalappan',
          description: 'Traditional Sri Lankan dessert made with coconut milk, jaggery, and spices',
          price: 350.00,
          rating: 4.5,
          imageUrl: watalappanImage,
          category: 'Dessert',
          ingredients: ['Coconut Milk', 'Jaggery', 'Eggs', 'Cardamom', 'Nutmeg'],
        ),
      ],
    ),
  ];
}

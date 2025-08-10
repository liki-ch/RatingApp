/// User authentication state and management
class UserService {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  // Current user state
  bool _isLoggedIn = false;
  bool _isGuestMode = false;
  String? _userName;
  String? _userEmail;

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  bool get isGuestMode => _isGuestMode;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  
  bool get hasUserAccess => _isLoggedIn || _isGuestMode;

  // Authentication methods
  void signIn(String name, String email) {
    _isLoggedIn = true;
    _isGuestMode = false;
    _userName = name;
    _userEmail = email;
  }

  void signUp(String name, String email) {
    _isLoggedIn = true;
    _isGuestMode = false;
    _userName = name;
    _userEmail = email;
  }

  void continueAsGuest() {
    _isLoggedIn = false;
    _isGuestMode = true;
    _userName = 'Guest User';
    _userEmail = null;
  }

  void signOut() {
    _isLoggedIn = false;
    _isGuestMode = false;
    _userName = null;
    _userEmail = null;
  }

  // Guest limitations
  bool canRateRestaurants() => _isLoggedIn;
  bool canSaveFavorites() => _isLoggedIn;
  bool canLeaveReviews() => _isLoggedIn;

  // Show upgrade prompt for guest users
  String getUpgradeMessage(String feature) {
    if (_isGuestMode) {
      return 'Sign up to $feature and save your preferences!';
    }
    return '';
  }
}

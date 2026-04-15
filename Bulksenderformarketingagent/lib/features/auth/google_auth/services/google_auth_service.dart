import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GoogleAuthService {
  static final GoogleAuthService _instance = GoogleAuthService._internal();
  factory GoogleAuthService() => _instance;
  GoogleAuthService._internal();

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );

  GoogleSignInAccount? _currentUser;
  
  GoogleSignInAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;

  /// Initialize and check if user is already signed in
  Future<bool> initialize() async {
    try {
      print('🔐 Initializing Google Auth...');
      
      // Check if user was previously signed in
      final prefs = await SharedPreferences.getInstance();
      final wasSignedIn = prefs.getBool('google_signed_in') ?? false;
      
      if (wasSignedIn) {
        print('📱 Attempting silent sign-in...');
        _currentUser = await _googleSignIn.signInSilently();
        
        if (_currentUser != null) {
          print('✅ Silent sign-in successful: ${_currentUser!.email}');
          return true;
        }
      }
      
      print('❌ No previous sign-in found');
      return false;
    } catch (e) {
      print('❌ Initialize error: $e');
      return false;
    }
  }

  /// Sign in with Google
  Future<GoogleSignInAccount?> signIn() async {
    try {
      print('🚀 Starting Google Sign-In...');
      
      _currentUser = await _googleSignIn.signIn();
      
      if (_currentUser != null) {
        print('✅ Sign-in successful!');
        print('👤 Name: ${_currentUser!.displayName}');
        print('📧 Email: ${_currentUser!.email}');
        print('🖼️ Photo: ${_currentUser!.photoUrl}');
        
        // Save sign-in state
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('google_signed_in', true);
        await prefs.setString('user_email', _currentUser!.email);
        await prefs.setString('user_name', _currentUser!.displayName ?? '');
        await prefs.setString('user_photo', _currentUser!.photoUrl ?? '');
        
        return _currentUser;
      }
      
      print('❌ Sign-in cancelled by user');
      return null;
    } catch (e) {
      print('❌ Sign-in error: $e');
      return null;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      print('🚪 Signing out...');
      
      await _googleSignIn.signOut();
      _currentUser = null;
      
      // Clear saved state
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('google_signed_in', false);
      await prefs.remove('user_email');
      await prefs.remove('user_name');
      await prefs.remove('user_photo');
      
      print('✅ Sign-out successful');
    } catch (e) {
      print('❌ Sign-out error: $e');
    }
  }

  /// Get user info from SharedPreferences
  Future<Map<String, String>> getUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'email': prefs.getString('user_email') ?? '',
      'name': prefs.getString('user_name') ?? '',
      'photo': prefs.getString('user_photo') ?? '',
    };
  }

  /// Disconnect (revoke access)
  Future<void> disconnect() async {
    try {
      print('🔌 Disconnecting Google account...');
      await _googleSignIn.disconnect();
      _currentUser = null;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      
      print('✅ Disconnect successful');
    } catch (e) {
      print('❌ Disconnect error: $e');
    }
  }
}

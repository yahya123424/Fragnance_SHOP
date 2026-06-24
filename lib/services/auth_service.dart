import '../models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;

  User? get currentUser => _currentUser;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (email == 'admin@fragrance.com' && password == 'admin123') {
      _currentUser = User(
        id: 'admin-001',
        email: email,
        name: 'Admin',
        role: 'admin',
      );
      return true;
    } else if (email == 'customer@test.com' && password == 'customer123') {
      _currentUser = User(
        id: 'cust-001',
        email: email,
        name: 'John Doe',
        phone: '+1234567890',
        role: 'customer',
        address: '123 Main St, City',
      );
      return true;
    }
    return false;
  }

  Future<bool> signup(String email, String password, String name) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      role: 'customer',
    );
    return true;
  }

  Future<void> logout() async {
    _currentUser = null;
  }

  Future<bool> resetPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }
}

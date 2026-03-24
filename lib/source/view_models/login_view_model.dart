import 'dart:developer';

import 'package:ac/core/utils/app_export.dart';

class LoginViewModel extends ChangeNotifier {
  final ApiServices _apiServices = ApiServices();

  String _email = '';
  String _password = '';
  bool _isLoading = false;
  bool _hidePassword = true;
  bool _isLoggedIn = false;
  String _errorMessage = '';

  /// GETTERS
  String get email => _email;

  String get password => _password;

  bool get isLoading => _isLoading;

  bool get hidePassword => _hidePassword;

  bool get isLoggedIn => _isLoggedIn;

  String get errorMessage => _errorMessage;

  /// SETTERS
  void setEmail(String email) {
    _email = email;
    notifyListeners();
  }

  void setPassword(String password) {
    _password = password;
    notifyListeners();
  }

  void toggleHidePassword() {
    _hidePassword = !_hidePassword;
    notifyListeners();
  }

  /// LOGIN
  Future<void> login() async {
    _isLoading = true;
    _errorMessage = '';
    _isLoggedIn = false;
    notifyListeners();

    try {
      final LoginModel data = await _apiServices.supplierLogin(
        userName: _email,
        password: _password,
      );

      if (data.status == true && data.customer != null) {
        _isLoggedIn = true;

        /// Save login state
        await AppPreferences.instance.setIsLoggedIn(
          jsonEncode(data.customer?.toJson()),
        );
      } else {
        showSnackBar(
          'Login Failed',
          data.message,
          backgroundColor: Colors.black,
          colorText: Colors.white,
        );
      }
    } catch (error, stack) {
      _errorMessage = 'An error occurred during login.';
      log('Login error: $error');
      log(stack.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// RESET
  void resetEverything() {
    _email = '';
    _password = '';
    _isLoggedIn = false;
    _errorMessage = '';
    notifyListeners();
  }
}

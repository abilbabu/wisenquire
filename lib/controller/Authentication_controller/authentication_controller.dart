import 'package:flutter/material.dart';

class AuthenticationController with ChangeNotifier {
  // countary info controller>>>
  
  String? _selectedCountry;
  String? _selectindustry;

  String? get selectedCountry => _selectedCountry;
  String? get selectindustry => _selectindustry;

  void setCountry(String? country) {
    _selectedCountry = country;
    notifyListeners();
  }

  void setIndustry(String? industry) {
    print("Hello -------------------");
    _selectindustry = industry;
    notifyListeners();
  }
  // login screen controller>>>

     // password eye visibilty section 
  bool _passwordVisible = false;
  bool get passwordVisible => _passwordVisible;
  void getPasswordVisibility() {
    _passwordVisible = !_passwordVisible;
    notifyListeners();
  }

  // Registration screen controller>>>

   // password eye visibilty section
  bool _passwordVisibleRg = false;
  bool _confirmPasswordVisible = false;
  bool get passwordVisibleRg => _passwordVisibleRg;
  bool get confirmPasswordVisible => _confirmPasswordVisible;
  void getsPasswordVisibility() {
    _passwordVisibleRg = !_passwordVisibleRg;
    notifyListeners();
  }

  void getconfirmPasswordVisible() {
    _confirmPasswordVisible = !_confirmPasswordVisible;
    notifyListeners();
  }
}
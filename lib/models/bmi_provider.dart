import 'package:bmi_calculator/widgets/gender_card.dart';
import 'package:flutter/material.dart';

class BmiProvider with ChangeNotifier {
  Gender? _selectedGender;
  int _height = 183;
  int _weight = 74;
  int _age = 19;

  Gender? get selectedGender => _selectedGender;
  int get height => _height;
  int get weight => _weight;
  int get age => _age;

  void selectGender(Gender gender) {
    _selectedGender = gender;
    notifyListeners();
  }

  void setHeight(int height) {
    _height = height;
    notifyListeners();
  }

  void incrementWeight() {
    _weight++;
    notifyListeners();
  }

  void decrementWeight() {
    if (_weight > 1) {
      _weight--;
      notifyListeners();
    }
  }

  void incrementAge() {
    _age++;
    notifyListeners();
  }

  void decrementAge() {
    if (_age > 1) {
      _age--;
      notifyListeners();
    }
  }

  double calculateBmi() {
    double heightM = _height / 100;
    return _weight / (heightM * heightM);
  }
}

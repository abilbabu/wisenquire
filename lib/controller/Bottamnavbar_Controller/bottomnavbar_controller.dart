import 'package:flutter/widgets.dart';

class BottomnavbarController with ChangeNotifier {
  int currentIndex = 0;

  void setIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }
}

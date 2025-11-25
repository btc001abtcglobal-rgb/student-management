import 'package:flutter/material.dart';

class TeacherNavController extends ChangeNotifier {
  int _navIndex = 0; // index used for BottomNavigationBar
  int _screenIndex = 0; // index used for screens list

  int get currentIndex => _navIndex;

  int get screenIndex => _screenIndex;

  void changeIndex(int index) {
    if (index == 2) return; // ignore center AI button

    _navIndex = index;

    // Map navIndex to screens list
    _screenIndex = index > 2 ? index - 1 : index;
    notifyListeners();
  }
}

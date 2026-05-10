import 'package:flutter/material.dart';
import '../model/doctor_model.dart';

class FavoriteProvider extends ChangeNotifier {
  List<Doctors> favorites = [];

  void toggleFavorite(Doctors doctor) {
    if (favorites.any((d) => d.id == doctor.id)) {
      favorites.removeWhere((d) => d.id == doctor.id);
    } else {
      favorites.add(doctor);
    }
    notifyListeners();
  }

  bool isFavorite(Doctors doctor) {
    return favorites.any((d) => d.id == doctor.id);
  }
}
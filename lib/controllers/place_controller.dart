import 'package:flutter/material.dart';
import '../models/place_model.dart';

class PlaceController extends ChangeNotifier {
  final List<Place> _places = [];

  List<Place> get places => _places;

  void addPlace(Place place) {
    debugPrint('LOG: Lugar agregado -> ${place.name}');
    _places.add(place);
    notifyListeners();
  }

  void removePlace(int index) {
    debugPrint('LOG: Lugar eliminado -> ${_places[index].name}');
    _places.removeAt(index);
    notifyListeners();
  }
}

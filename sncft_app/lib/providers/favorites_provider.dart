import 'package:flutter/foundation.dart';
import '../services/database_helper.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _favoriteStations = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get favoriteStations => _favoriteStations;
  bool get isLoading => _isLoading;

  Future<void> loadFavorites(int userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _favoriteStations =
          await DatabaseHelper.instance.getFavoriteStations(userId);
    } catch (e) {
      if (kDebugMode) print('Error loading favorites: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> toggleStationFavorite(
      int userId, String name, String nameAr, String line) async {
    try {
      final isFav =
          await DatabaseHelper.instance.isFavoriteStation(userId, name);
      if (isFav) {
        await DatabaseHelper.instance.deleteFavoriteStation(userId, name);
        _favoriteStations.removeWhere((item) => item['name'] == name);
      } else {
        await DatabaseHelper.instance
            .insertFavoriteStation(userId, name, nameAr, line);
        _favoriteStations.add({
          'user_id': userId,
          'name': name,
          'name_ar': nameAr,
          'line': line,
        });
      }
      notifyListeners();
      return !isFav;
    } catch (e) {
      if (kDebugMode) print('Error toggling station favorite: $e');
      return false;
    }
  }

  bool isStationFavorite(String name) {
    return _favoriteStations.any((item) => item['name'] == name);
  }

  void clearFavorites() {
    _favoriteStations = [];
    notifyListeners();
  }
}
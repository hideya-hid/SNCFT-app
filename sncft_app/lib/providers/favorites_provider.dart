import 'package:flutter/foundation.dart';
import '../services/database_helper.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _favoriteStations = [];
  List<Map<String, dynamic>> _favoriteTrains = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get favoriteStations => _favoriteStations;
  List<Map<String, dynamic>> get favoriteTrains => _favoriteTrains;
  bool get isLoading => _isLoading;

  // Load all favorites for the user
  Future<void> loadFavorites(int userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _favoriteStations =
          await DatabaseHelper.instance.getFavoriteStations(userId);
      _favoriteTrains = await DatabaseHelper.instance.getFavoriteTrains(userId);
    } catch (e) {
      if (kDebugMode) print('Error loading favorites: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Toggle favorite station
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
      return !isFav; // Returns true if added, false if removed
    } catch (e) {
      if (kDebugMode) print('Error toggling station favorite: $e');
      return false;
    }
  }

  // Toggle favorite train
  Future<bool> toggleTrainFavorite(
      int userId, String trainId, String route, String dep, String arr) async {
    try {
      final isFav =
          await DatabaseHelper.instance.isFavoriteTrain(userId, trainId);
      if (isFav) {
        await DatabaseHelper.instance.deleteFavoriteTrain(userId, trainId);
        _favoriteTrains.removeWhere((item) => item['train_id'] == trainId);
      } else {
        await DatabaseHelper.instance
            .insertFavoriteTrain(userId, trainId, route, dep, arr);
        _favoriteTrains.add({
          'user_id': userId,
          'train_id': trainId,
          'route': route,
          'dep': dep,
          'arr': arr,
        });
      }
      notifyListeners();
      return !isFav; // Returns true if added, false if removed
    } catch (e) {
      if (kDebugMode) print('Error toggling train favorite: $e');
      return false;
    }
  }

  // Check if a station is favorite
  bool isStationFavorite(String name) {
    return _favoriteStations.any((item) => item['name'] == name);
  }

  // Check if a train is favorite
  bool isTrainFavorite(String trainId) {
    return _favoriteTrains.any((item) => item['train_id'] == trainId);
  }

  // Clear favorites on logout
  void clearFavorites() {
    _favoriteStations = [];
    _favoriteTrains = [];
    notifyListeners();
  }
}

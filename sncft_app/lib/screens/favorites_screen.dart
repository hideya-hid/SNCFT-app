import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../providers/favorites_provider.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final favProvider = context.watch<FavoritesProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Mes Favoris',
          style: TextStyle(
            color: Color(0xFF001F54),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF001F54),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF001F54),
          tabs: const [
            Tab(icon: Icon(Icons.location_on_outlined), text: 'Gares'),
            Tab(icon: Icon(Icons.train_outlined), text: 'Trains'),
          ],
        ),
      ),
      body: favProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildStationsFavorites(context, favProvider),
                _buildTrainsFavorites(context, favProvider),
              ],
            ),
    );
  }

  Widget _buildStationsFavorites(
      BuildContext context, FavoritesProvider favProvider) {
    final stations = favProvider.favoriteStations;

    if (stations.isEmpty) {
      return _buildEmptyState(
        Icons.location_off_outlined,
        'Aucune gare favorite',
        'Ajoutez des gares depuis la recherche ou la carte.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: stations.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final station = stations[index];
        return _buildStationCard(context, favProvider, station);
      },
    );
  }

  Widget _buildStationCard(BuildContext context, FavoritesProvider favProvider,
      Map<String, dynamic> station) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF001F54).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.location_on,
                color: Color(0xFF001F54), size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  station['name'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF001F54),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  station['name_ar'] ?? '',
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    station['line'] ?? '',
                    style: const TextStyle(
                      color: Color(0xFFB45309),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () async {
              await favProvider.toggleStationFavorite(
                AppConfig.offlineUserId,
                station['name'] ?? '',
                station['name_ar'] ?? '',
                station['line'] ?? '',
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${station['name']} retiré des favoris'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            icon:
                const Icon(Icons.favorite, color: Color(0xFFEF4444), size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildTrainsFavorites(
      BuildContext context, FavoritesProvider favProvider) {
    final trains = favProvider.favoriteTrains;

    if (trains.isEmpty) {
      return _buildEmptyState(
        Icons.train_outlined,
        'Aucun train favori',
        'Ajoutez des trains depuis l\'écran de suivi en direct.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: trains.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final train = trains[index];
        return _buildTrainFavCard(context, favProvider, train);
      },
    );
  }

  Widget _buildTrainFavCard(BuildContext context, FavoritesProvider favProvider,
      Map<String, dynamic> train) {
    final trainId = train['train_id'] ?? '';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF001F54).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.train, color: Color(0xFF001F54), size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trainId,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF001F54),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  train['route'] ?? '',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.arrow_upward,
                        size: 12, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(train['dep'] ?? '',
                        style: const TextStyle(
                            fontSize: 12,
                            color: Colors.green,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(width: 12),
                    const Icon(Icons.arrow_downward,
                        size: 12, color: Colors.red),
                    const SizedBox(width: 4),
                    Text(train['arr'] ?? '',
                        style: const TextStyle(
                            fontSize: 12,
                            color: Colors.red,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () async {
              await favProvider.toggleTrainFavorite(
                AppConfig.offlineUserId,
                trainId,
                train['route'] ?? '',
                train['dep'] ?? '',
                train['arr'] ?? '',
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$trainId retiré des favoris'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            icon:
                const Icon(Icons.favorite, color: Color(0xFFEF4444), size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(IconData icon, String title, String subtitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 72, color: Colors.grey.withValues(alpha: 0.4)),
          const SizedBox(height: 16),
          Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF001F54))),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

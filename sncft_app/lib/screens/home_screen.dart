import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../providers/favorites_provider.dart';
import '../services/live_gps_service.dart';
import 'live_tracking_screen.dart';
import 'favorites_screen.dart';
import '../data/lines_data.dart';
import '../models/train.dart';
import '../models/station.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      _HomeTab(
        onNavigateTo: (index) => setState(() => _currentIndex = index),
        onOpenSearch: _openSearch,
      ),
      const LiveTrackingScreen(),
      const FavoritesScreen(),
    ];
  }

  void _openSearch() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const _SearchSheet(),
    );
  }

  void _openNotifications() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => const _NotificationsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: _buildDrawer(context),
      appBar: _currentIndex == 0
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.menu, color: Color(0xFF001F54)),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              title: Center(
                child: Image.asset(
                  'assets/images/Logo_SNCFT.png',
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
              actions: [
                IconButton(
                  icon: Stack(
                    children: [
                      const Icon(Icons.notifications_none,
                          color: Color(0xFF001F54)),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFFEF4444),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  onPressed: _openNotifications,
                ),
              ],
            )
          : null,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF001F54),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.train), label: 'Trains'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: 'Favoris'),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF001F54), Color(0xFF034078)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/images/Logo_SNCFT.png',
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Text(
                    'SNCFT',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Suivi des Trains en Temps Réel',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          _buildDrawerItem(Icons.home_outlined, 'Accueil', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 0);
          }),
          _buildDrawerItem(Icons.train_outlined, 'Suivi en direct', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 1);
          }),
          _buildDrawerItem(Icons.favorite_outline, 'Mes Favoris', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 2);
          }),
          const Divider(),
          _buildDrawerItem(Icons.notifications_outlined, 'Alertes', () {
            Navigator.pop(context);
            _openNotifications();
          }),
          _buildDrawerItem(Icons.search, 'Rechercher une gare', () {
            Navigator.pop(context);
            _openSearch();
          }),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  ListTile _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF001F54)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: onTap,
    );
  }
}


// Onglet Accueil

class _HomeTab extends StatelessWidget {
  final ValueChanged<int> onNavigateTo;
  final VoidCallback onOpenSearch;

  const _HomeTab({required this.onNavigateTo, required this.onOpenSearch});

  @override
  Widget build(BuildContext context) {
    final liveTrains = context.watch<LiveGpsService>().trains.values.toList()
      ..sort((a, b) => b.lastUpdate.compareTo(a.lastUpdate));
    final nearbyTrains = liveTrains.take(3).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const Text(
                  'Suivez vos trains',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF001F54)),
                ),
                const Text(
                  'en temps réel',
                  style: TextStyle(fontSize: 22, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/sncft_hero.jpg',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

          // Search Bar (interactive)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: GestureDetector(
              onTap: onOpenSearch,
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.location_on, color: Color(0xFF001F54)),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Où souhaitez-vous aller ?',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF001F54)),
                          ),
                          Text(
                            'Rechercher une gare ou une destination',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          // Quick Actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _buildQuickAction(context, Icons.train, 'Trains en\ntemps réel',
                      () => onNavigateTo(1)),
                ),
                Expanded(
                  child: _buildQuickAction(context, Icons.map_outlined,
                      'Plan du\nréseau', () => _showNetworkMap(context)),
                ),
                Expanded(
                  child: _buildQuickAction(context, Icons.access_time, 'Horaires',
                      () => _openHoraires(context)),
                ),
                Expanded(
                  child: _buildQuickAction(context, Icons.notifications_active_outlined,
                      'Alertes', () => _showAlerts(context)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Nearby Trains Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Trains en circulation',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF001F54)),
                ),
                TextButton(
                  onPressed: () => onNavigateTo(1),
                  child: const Text('Voir tout >',
                      style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ),

          if (nearbyTrains.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    Icon(Icons.train_outlined, color: Colors.grey, size: 32),
                    SizedBox(height: 8),
                    Text(
                      'Aucun train live pour le moment',
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: nearbyTrains.length,
              itemBuilder: (context, index) {
                return _buildLiveTrainItem(context, nearbyTrains[index]);
              },
            ),

          // Promo Banner
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: GestureDetector(
              onTap: () => onNavigateTo(1),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF001F54), Color(0xFF034078)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.confirmation_number_outlined,
                        color: Colors.white, size: 30),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Suivi en temps réel',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                          Text(
                            'Voir tous les trains en circulation',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        color: Colors.white, size: 16),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildQuickAction(
      BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF001F54)),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10, color: Color(0xFF001F54)),
          ),
        ],
      ),
    );
  }

  Widget _buildTrainItem(
    BuildContext context,
    String id,
    String route,
    String dep,
    String arr,
    String status,
    Color statusColor,
    String details,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: GestureDetector(
        onTap: () => _showTrainDetails(
            context, id, route, dep, arr, status, statusColor, details),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child:
                    const Icon(Icons.train, color: Color(0xFF001F54), size: 20),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(id,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(route,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 5),
                    Text('Départ : $dep',
                        style: const TextStyle(
                            color: Color(0xFF001F54),
                            fontSize: 12,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(status,
                      style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                  const SizedBox(height: 5),
                  Text('Arrivée : $arr',
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLiveTrainItem(BuildContext context, Train train) {
    final route = '${train.lastStation} -> ${train.destination}';
    final status = train.status.isEmpty ? 'En circulation' : train.status;
    final normalizedStatus = status.toLowerCase();
    final isStopped =
        normalizedStatus.contains('arret') || normalizedStatus.contains('arrêt');
    final statusColor = isStopped ? Colors.orange : Colors.green;
    final details =
        'Vitesse : ${train.speed.toStringAsFixed(0)} km/h. Derniere position recue pour ${train.id}.';

    return _buildTrainItem(
      context,
      train.id,
      route,
      'Live',
      train.destination.isEmpty ? '-' : train.destination,
      status,
      statusColor,
      details,
    );
  }

  void _showTrainDetails(
      BuildContext context,
      String id,
      String route,
      String dep,
      String arr,
      String status,
      Color statusColor,
      String details) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) {
        return Consumer<FavoritesProvider>(
          builder: (context, favs, child) {
            final isFav = favs.isTrainFavorite(id);
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF001F54).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.train,
                            color: Color(0xFF001F54), size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(id,
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF001F54))),
                            Text(route,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav
                              ? const Color(0xFFEF4444)
                              : const Color(0xFF001F54),
                        ),
                        onPressed: () async {
                          final added = await favs.toggleTrainFavorite(
                            AppConfig.offlineUserId,
                            id,
                            route,
                            dep,
                            arr,
                          );
                          if (sheetContext.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(added
                                    ? '$id ajouté aux favoris'
                                    : '$id retiré des favoris'),
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(status,
                        style: TextStyle(
                            color: statusColor, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _infoChip(Icons.schedule, 'Départ', dep),
                      const Icon(Icons.arrow_forward, color: Colors.grey),
                      _infoChip(Icons.flag_outlined, 'Arrivée', arr),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(details,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 13)),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _infoChip(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF001F54), size: 20),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      ],
    );
  }

  void _showNetworkMap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const _NetworkMapScreen()),
    );
  }

  void _openHoraires(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => const LiveTrackingScreen(initialTab: 2)),
    );
  }

  void _showAlerts(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => const _AlertsSheet(),
    );
  }
}


// Sheet de recherche

class _SearchSheet extends StatefulWidget {
  const _SearchSheet();

  @override
  State<_SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends State<_SearchSheet> {
  final TextEditingController _controller = TextEditingController();
  List<Station> _results = [];

  static final List<Station> _allStations = (() {
    final seen = <String>{};
    return LinesData.allLines.values
        .expand((l) => l)
        .where((s) => seen.add(s.id))
        .toList();
  })();

  @override
  void initState() {
    super.initState();
    _results = _allStations.take(10).toList();
    _controller.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _controller.text.toLowerCase().trim();
    setState(() {
      if (q.isEmpty) {
        _results = _allStations.take(10).toList();
      } else {
        _results = _allStations
            .where((s) =>
                s.name.toLowerCase().contains(q) ||
                s.nameAr.contains(q) ||
                s.id.toLowerCase().contains(q))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Rechercher une gare...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF8F9FA),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          if (_results.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text('Aucune gare trouvée',
                  style: TextStyle(color: Colors.grey)),
            )
          else
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: _results.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, indent: 56),
                itemBuilder: (ctx, i) {
                  final s = _results[i];
                  return ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: s.isTerminus
                            ? const Color(0xFFF59E0B).withValues(alpha: 0.15)
                            : const Color(0xFF001F54).withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        s.isTerminus ? Icons.flag : Icons.location_on_outlined,
                        size: 16,
                        color: s.isTerminus
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFF001F54),
                      ),
                    ),
                    title: Text(s.name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(s.nameAr,
                        style: const TextStyle(fontFamily: 'Arial')),
                    trailing: s.isTerminus
                        ? const Chip(
                            label: Text('Terminus',
                                style: TextStyle(fontSize: 10)),
                            padding: EdgeInsets.zero,
                          )
                        : null,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LiveTrackingScreen()),
                      );
                    },
                  );
                },
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}


// Sheet notifications

class _NotificationsSheet extends StatelessWidget {
  const _NotificationsSheet();

  @override
  Widget build(BuildContext context) {
    final liveTrains = context.watch<LiveGpsService>().trains.values.toList()
      ..sort((a, b) => b.lastUpdate.compareTo(a.lastUpdate));
    
    final alerts = liveTrains.map((t) {
      final isStopped = t.status.toLowerCase().contains('arret') || t.status.toLowerCase().contains('arrêt');
      return {
        'icon': isStopped ? Icons.warning_amber_rounded : Icons.check_circle_outline,
        'color': isStopped ? 0xFFEF4444 : 0xFF10B981,
        'title': 'Train ${t.id} ${isStopped ? 'à l\'arrêt' : 'en circulation'}',
        'body': '${t.lastStation} → ${t.destination} · Vitesse: ${t.speed.toStringAsFixed(0)} km/h',
        'time': 'Mis à jour à ${t.lastUpdate.hour}:${t.lastUpdate.minute.toString().padLeft(2, '0')}'
      };
    }).toList();

    // Ajouter quelques notifications système statiques si besoin
    if (alerts.isEmpty) {
      alerts.add({
        'icon': Icons.info_outline,
        'color': 0xFF3B82F6,
        'title': 'Service opérationnel',
        'body': 'Toutes les lignes SNCFT fonctionnent normalement.',
        'time': 'Maintenant'
      });
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Alertes & Notifications Live',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Fermer')),
            ],
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final a = alerts[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(a['color'] as int).withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(a['icon'] as IconData,
                            color: Color(a['color'] as int), size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(a['title'] as String,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 13)),
                            Text(a['body'] as String,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                            const SizedBox(height: 2),
                            Text(a['time'] as String,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 11)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}


// Sheet alertes (Quick Action)

class _AlertsSheet extends StatelessWidget {
  const _AlertsSheet();

  @override
  Widget build(BuildContext context) {
    return const _NotificationsSheet();
  }
}


// écran Plan du réseau

class _NetworkMapScreen extends StatelessWidget {
  const _NetworkMapScreen();

  static const _lines = [
    {
      'name': 'Banlieue Sud',
      'route': 'Tunis à Erriadh',
      'color': 0xFF10B981,
      'stations': 18
    },
    {
      'name': 'Grandes Lignes (Gabès)',
      'route': 'Tunis à Gabès',
      'color': 0xFF3B82F6,
      'stations': 23
    },
    {
      'name': 'Grandes Lignes (Tozeur)',
      'route': 'Tunis à Tozeur',
      'color': 0xFF6366F1,
      'stations': 25
    },
    {
      'name': 'Nord-Ouest (Ghardimaou)',
      'route': 'Tunis à Ghardimaou',
      'color': 0xFFA855F7,
      'stations': 16
    },
    {
      'name': 'Nord-Ouest (Annaba)',
      'route': 'Tunis à Annaba',
      'color': 0xFF8B5CF6,
      'stations': 18
    },
    {
      'name': 'Ligne Nord (Bizerte)',
      'route': 'Tunis à Bizerte',
      'color': 0xFFEF4444,
      'stations': 10
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF001F54),
        title: const Text('Plan du Réseau',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Lignes SNCFT',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF001F54)),
            ),
            const SizedBox(height: 4),
            const Text('Tunisie Â· 6 lignes Â· Réseau national',
                style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: _lines.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (ctx, i) {
                  final line = _lines[i];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LiveTrackingScreen()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Color(line['color'] as int),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(line['name'] as String,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Color(0xFF001F54))),
                                const SizedBox(height: 4),
                                Text(line['route'] as String,
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 13)),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on_outlined,
                                        size: 13, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Text('${line['stations']} gares',
                                        style: const TextStyle(
                                            fontSize: 11, color: Colors.grey)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios,
                              size: 14, color: Colors.grey),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

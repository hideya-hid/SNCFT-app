import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../services/live_gps_service.dart';
import '../data/lines_data.dart';
import '../models/station.dart';
import '../widgets/train_card.dart';
import '../widgets/timeline_widget.dart';
import '../widgets/timetable_widget.dart';
import '../providers/favorites_provider.dart';

class LiveTrackingScreen extends StatefulWidget {
  final int initialTab;
  const LiveTrackingScreen({super.key, this.initialTab = 0});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedLine = 'banlieue';
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 3, vsync: this, initialIndex: widget.initialTab);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onLineChanged(String? newLine) {
    if (newLine != null) {
      setState(() {
        _selectedLine = newLine;
      });
      final stations = LinesData.allLines[newLine]!;
      if (stations.isNotEmpty) {
        final bounds = LatLngBounds.fromPoints(
          stations.map((s) => LatLng(s.lat, s.lng)).toList(),
        );
        _mapController.fitCamera(CameraFit.bounds(
            bounds: bounds, padding: const EdgeInsets.all(50)));
      }
    }
  }

  void _showTrainBottomSheet(BuildContext context, dynamic train) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      backgroundColor: const Color(0xFF0F172A),
      builder: (sheetContext) {
        return Consumer<FavoritesProvider>(
          builder: (context, favs, child) {
            final isFav = favs.isTrainFavorite(train.id);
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
                          color:
                              const Color(0xFFF59E0B).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.train,
                            color: Color(0xFFF59E0B), size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              train.id,
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                            Text(
                              'En route vers ${train.destination}',
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? const Color(0xFFEF4444) : Colors.white,
                        ),
                        onPressed: () async {
                          final route =
                              '${train.lastStation} → ${train.destination}';
                          final added = await favs.toggleTrainFavorite(
                            AppConfig.offlineUserId,
                            train.id,
                            route,
                            '00:00',
                            '00:00',
                          );
                          if (sheetContext.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(added
                                    ? '${train.id} ajouté aux favoris'
                                    : '${train.id} retiré des favoris'),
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
                  _infoRow('Statut', train.status,
                      isStatus: true, status: train.status),
                  const SizedBox(height: 10),
                  _infoRow('Vitesse', '${train.speed.toStringAsFixed(0)} km/h'),
                  const SizedBox(height: 10),
                  _infoRow('Dernière gare', train.lastStation),
                  const SizedBox(height: 10),
                  _infoRow('Destination', train.destination),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showStationBottomSheet(BuildContext context, Station station) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      backgroundColor: const Color(0xFF0F172A),
      builder: (sheetContext) {
        return Consumer<FavoritesProvider>(
          builder: (context, favs, child) {
            final isFav = favs.isStationFavorite(station.name);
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
                          color: station.isTerminus
                              ? const Color(0xFFF59E0B).withValues(alpha: 0.15)
                              : Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          station.isTerminus ? Icons.flag : Icons.location_on,
                          color: station.isTerminus
                              ? const Color(0xFFF59E0B)
                              : Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(station.name,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                            Text(station.nameAr,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 15)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? const Color(0xFFEF4444) : Colors.white,
                        ),
                        onPressed: () async {
                          final lineName = _selectedLine == 'banlieue'
                              ? 'Banlieue Sud'
                              : _selectedLine
                                  .toUpperCase()
                                  .replaceAll('-', ' ');
                          final added = await favs.toggleStationFavorite(
                            AppConfig.offlineUserId,
                            station.name,
                            station.nameAr,
                            lineName,
                          );
                          if (sheetContext.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(added
                                    ? '${station.name} ajoutée aux favoris'
                                    : '${station.name} retirée des favoris'),
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (station.isTerminus)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('Gare Terminus',
                          style: TextStyle(
                              color: Color(0xFFF59E0B),
                              fontWeight: FontWeight.bold,
                              fontSize: 13)),
                    ),
                  const SizedBox(height: 12),
                  _infoRow('Latitude', station.lat.toStringAsFixed(4)),
                  const SizedBox(height: 8),
                  _infoRow('Longitude', station.lng.toStringAsFixed(4)),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _infoRow(String label, String value,
      {bool isStatus = false, String status = ''}) {
    Color valueColor = Colors.white;
    if (isStatus) {
      final isStopped = status.toLowerCase().contains('arrêt');
      valueColor = isStopped ? Colors.red.shade300 : Colors.blue.shade300;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        Text(value,
            style: TextStyle(
                color: valueColor, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final gpsService = context.watch<LiveGpsService>();
    final currentStations = LinesData.allLines[_selectedLine]!;

    final currentTrains = gpsService.trains.values.where((t) {
      if (_selectedLine == 'banlieue')
        return !t.id.startsWith('GL') &&
            !t.id.startsWith('NO') &&
            !t.id.startsWith('BIZ');
      if (_selectedLine == 'gl-tozeur')
        return t.id.startsWith('GL') &&
            (t.destination.toLowerCase().contains('tozeur') ||
                t.lastStation.toLowerCase().contains('tozeur') ||
                t.id == 'GL-5/57' ||
                t.id == 'GL-5/90');
      if (_selectedLine == 'gl-gabes')
        return t.id.startsWith('GL') &&
            (t.destination.toLowerCase().contains('gabès') ||
                t.lastStation.toLowerCase().contains('gabès') ||
                t.id == 'GL-5/73');
      if (_selectedLine == 'no-annaba')
        return t.id.startsWith('NO') &&
            (t.destination.toLowerCase().contains('annaba') ||
                t.id == 'NO-TM1' ||
                t.id == 'NO-TM2');
      if (_selectedLine == 'no-ghardimaou')
        return t.id.startsWith('NO') &&
            !t.destination.toLowerCase().contains('annaba');
      if (_selectedLine == 'biz') return t.id.startsWith('BIZ');
      return false;
    }).toList();

    return Scaffold(
      body: Stack(
        children: [
          // Carte
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(36.74, 10.28),
              initialZoom: 11.5,
              maxZoom: 18,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'com.sncft.app',
                maxNativeZoom: 18,
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: currentStations
                        .map((s) => LatLng(s.lat, s.lng))
                        .toList(),
                    color: _getLineColor(_selectedLine).withValues(alpha: 0.7),
                    strokeWidth: 5,
                    isDotted: true,
                  ),
                ],
              ),
              // Marqueurs des gares (cliquables)
              MarkerLayer(
                markers: currentStations
                    .map((s) => Marker(
                          point: LatLng(s.lat, s.lng),
                          width: 28,
                          height: 28,
                          child: GestureDetector(
                            onTap: () => _showStationBottomSheet(context, s),
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F172A)
                                    .withValues(alpha: 0.85),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: s.isTerminus
                                      ? const Color(0xFFF59E0B)
                                      : _getLineColor(_selectedLine),
                                  width: 2.5,
                                ),
                              ),
                              child: const Icon(Icons.location_on,
                                  size: 14, color: Colors.white),
                            ),
                          ),
                        ))
                    .toList(),
              ),
              // Marqueurs des trains (cliquables)
              MarkerLayer(
                markers: currentTrains
                    .map((t) => Marker(
                          point: LatLng(t.lat, t.lng),
                          width: 44,
                          height: 44,
                          child: GestureDetector(
                            onTap: () => _showTrainBottomSheet(context, t),
                            child: _TrainMarker(train: t),
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),

          // Header
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: _HeaderPanel(
              selectedLine: _selectedLine,
              onLineChanged: _onLineChanged,
              isConnected: gpsService.isConnected,
            ),
          ),

          // Panneau inférieur
          DraggableScrollableSheet(
            initialChildSize: 0.35,
            minChildSize: 0.1,
            maxChildSize: 0.85,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.95),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.1)),
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    TabBar(
                      controller: _tabController,
                      indicatorColor: const Color(0xFFF59E0B),
                      labelColor: const Color(0xFFF59E0B),
                      unselectedLabelColor: Colors.grey,
                      tabs: const [
                        Tab(text: 'Suivi Live'),
                        Tab(text: 'Gares'),
                        Tab(text: 'Horaires'),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          _LiveTrackingTab(
                              trains: currentTrains,
                              scrollController: scrollController),
                          TimelineWidget(
                              stations: currentStations,
                              scrollController: scrollController),
                          TimetableWidget(
                              line: _selectedLine,
                              scrollController: scrollController),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Color _getLineColor(String line) {
    switch (line) {
      case 'banlieue':
        return const Color(0xFF10B981);
      case 'gl-tozeur':
      case 'gl-gabes':
        return const Color(0xFF3B82F6);
      case 'no-annaba':
      case 'no-ghardimaou':
        return const Color(0xFFA855F7);
      case 'biz':
        return const Color(0xFFEF4444);
      default:
        return Colors.grey;
    }
  }
}

class _HeaderPanel extends StatelessWidget {
  final String selectedLine;
  final ValueChanged<String?> onLineChanged;
  final bool isConnected;

  const _HeaderPanel({
    required this.selectedLine,
    required this.onLineChanged,
    required this.isConnected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A).withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/images/Logo_SNCFT.png',
                      height: 30,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Text(
                        'SNCFT ',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Suivi',
                      style: TextStyle(
                          color: Color(0xFFF59E0B),
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                    const Spacer(),
                    _StatusBadge(isConnected: isConnected),
                  ],
                ),
                const SizedBox(height: 8),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedLine,
                    isExpanded: true,
                    dropdownColor: const Color(0xFF1E293B),
                    style: const TextStyle(color: Colors.white),
                    items: const [
                      DropdownMenuItem(
                          value: 'banlieue',
                          child: Text('Banlieue Sud (Tunis - Erriadh)')),
                      DropdownMenuItem(
                          value: 'gl-tozeur',
                          child: Text('Grandes Lignes (Tunis - Tozeur)')),
                      DropdownMenuItem(
                          value: 'gl-gabes',
                          child: Text('Grandes Lignes (Tunis - Gabès)')),
                      DropdownMenuItem(
                          value: 'no-annaba',
                          child: Text('Grandes Lignes (Tunis - Annaba)')),
                      DropdownMenuItem(
                          value: 'no-ghardimaou',
                          child: Text('Grandes Lignes (Tunis - Ghardimaou)')),
                      DropdownMenuItem(
                          value: 'biz',
                          child: Text('Ligne Nord (Tunis - Bizerte)')),
                    ],
                    onChanged: onLineChanged,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isConnected;
  const _StatusBadge({required this.isConnected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isConnected
            ? Colors.green.withValues(alpha: 0.1)
            : Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: isConnected
                ? Colors.green.withValues(alpha: 0.3)
                : Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            isConnected ? Icons.sensors : Icons.sensors_off,
            size: 14,
            color: isConnected ? Colors.greenAccent : Colors.redAccent,
          ),
          const SizedBox(width: 6),
          Text(
            isConnected ? 'ESP32 LIVE' : 'HORS LIGNE',
            style: TextStyle(
              color: isConnected ? Colors.greenAccent : Colors.redAccent,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrainMarker extends StatelessWidget {
  final dynamic train;
  const _TrainMarker({required this.train});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFF59E0B), width: 2),
          ),
        ),
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: const Color(0xFF0B0F19),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFF59E0B), width: 2),
          ),
          child: const Center(
            child: Icon(Icons.train, size: 14, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _LiveTrackingTab extends StatelessWidget {
  final List<dynamic> trains;
  final ScrollController scrollController;

  const _LiveTrackingTab(
      {required this.trains, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    if (trains.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.train_outlined, size: 48, color: Colors.grey),
            SizedBox(height: 12),
            Text('Aucun train en circulation',
                style: TextStyle(color: Colors.grey, fontSize: 15)),
            SizedBox(height: 4),
            Text('sur cette ligne',
                style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      );
    }
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: trains.length,
      itemBuilder: (context, index) {
        return TrainCard(train: trains[index]);
      },
    );
  }
}

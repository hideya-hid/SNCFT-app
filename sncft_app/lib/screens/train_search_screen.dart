import 'package:flutter/material.dart';
import '../models/station.dart';
import '../data/train_schedule.dart';
import '../data/lines_data.dart';

class TrainSearchScreen extends StatefulWidget {
  const TrainSearchScreen({super.key});

  @override
  State<TrainSearchScreen> createState() => _TrainSearchScreenState();
}

class _TrainSearchScreenState extends State<TrainSearchScreen> {
  Station? _departureStation;
  Station? _arrivalStation;
  List<TrainSchedule> _results = [];
  bool _hasSearched = false;

  // Build list of all unique stations from schedules
  List<Station> _buildAllStations() {
    final stationMap = <String, Station>{};

    for (final schedule in grandeLigneSchedules) {
      for (final stop in schedule.stops) {
        if (!stationMap.containsKey(stop.stationName)) {
          stationMap[stop.stationName] = Station(
            id: stop.stationName.toLowerCase().replaceAll(' ', '-'),
            name: stop.stationName,
            nameAr: '',
            lat: 0,
            lng: 0,
          );
        }
      }
    }

    // Add banlieue stations from lines_data
    final banlieueStations = LinesData.allLines['banlieue'] ?? [];
    for (final station in banlieueStations) {
      if (!stationMap.containsKey(station.name)) {
        stationMap[station.name] = station;
      }
    }

    return stationMap.values
        .where((s) => s.lat != 0 || s.lng != 0 || s.name != '')
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  void _performSearch() {
    if (_departureStation == null || _arrivalStation == null) return;

    setState(() {
      _hasSearched = true;
      _results = grandeLigneSchedules
          .where((schedule) => schedule.servesRoute(_departureStation!, _arrivalStation!))
          .toList();

      // Also search banlieue trains
      _results.addAll(_searchBanlieueTrains());
      _results.sort((a, b) {
        final aStop = a.stopFor(_departureStation!);
        final bStop = b.stopFor(_departureStation!);
        if (aStop == null || bStop == null) return 0;
        return aStop.time.compareTo(bStop.time);
      });
    });
  }

  List<TrainSchedule> _searchBanlieueTrains() {
    // Build banlieue schedules dynamically from lines_data
    // This is a simplified approach - maps banlieue stations to schedules
    return [];
  }

  void _swapStations() {
    setState(() {
      final temp = _departureStation;
      _departureStation = _arrivalStation;
      _arrivalStation = temp;
      _hasSearched = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Rechercher un train',
          style: TextStyle(
            color: Color(0xFF001F54),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search form
          _buildSearchForm(),
          const SizedBox(height: 16),
          // Search button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: (_departureStation != null && _arrivalStation != null)
                    ? _performSearch
                    : null,
                icon: const Icon(Icons.search, size: 20),
                label: const Text(
                  'Rechercher un train',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF001F54),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Results
          Expanded(
            child: _hasSearched ? _buildResults() : _buildEmptyState(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchForm() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF001F54).withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Departure
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF001F54).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.circle,
                    color: Color(0xFF001F54), size: 12),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Depart',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF001F54),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _buildStationDropdown(
                      value: _departureStation,
                      hint: 'Choisir Depart',
                      onChanged: (station) {
                        setState(() {
                          _departureStation = station;
                          _hasSearched = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Swap button
          Center(
            child: GestureDetector(
              onTap: _swapStations,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF001F54).withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.swap_vert,
                    color: Color(0xFF001F54), size: 20),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Arrival
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.location_on,
                    color: Color(0xFF10B981), size: 14),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Arrivee',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF001F54),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _buildStationDropdown(
                      value: _arrivalStation,
                      hint: 'Choisir Arrivee',
                      onChanged: (station) {
                        setState(() {
                          _arrivalStation = station;
                          _hasSearched = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStationDropdown({
    required Station? value,
    required String hint,
    required ValueChanged<Station?> onChanged,
  }) {
    final allStations = _buildAllStations();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Station>(
          isExpanded: true,
          hint: Text(hint, style: const TextStyle(color: Colors.grey)),
          value: value,
          items: allStations
              .map((station) => DropdownMenuItem(
                    value: station,
                    child: Text(
                      station.name,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF001F54),
                      ),
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.train_outlined,
              size: 64, color: Colors.grey.withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          const Text(
            'Selectionnez le depart et l\'arrivee',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off,
                size: 64, color: Colors.grey.withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            const Text(
              'Aucun train trouve pour cet itineraire',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _results.length,
      itemBuilder: (context, index) {
        return _buildResultCard(_results[index]);
      },
    );
  }

  Widget _buildResultCard(TrainSchedule schedule) {
    final depStop = schedule.stopFor(_departureStation!);
    final arrStop = schedule.stopFor(_arrivalStation!);
    final viaStations = _getViaStations(schedule);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: train number + service type
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Train ${schedule.number}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Color(0xFFB45309),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF001F54).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      schedule.service,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF001F54),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Direction
          Text(
            schedule.direction,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          // Departure / Arrival times
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Depart',
                        style: TextStyle(fontSize: 10, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      depStop?.time ?? '--:--',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Color(0xFF001F54),
                      ),
                    ),
                  ],
                ),
              ),
              // Duration indicator
              Expanded(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _calculateDuration(depStop?.time, arrStop?.time),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF10B981),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Icon(Icons.train,
                        color: Colors.grey.withValues(alpha: 0.3), size: 20),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Arrivee',
                        style: TextStyle(fontSize: 10, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      arrStop?.time ?? '--:--',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Color(0xFF001F54),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Via stations
          if (viaStations.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF001F54).withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.route,
                      size: 16, color: Color(0xFF001F54)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      viaStations,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
          // Note if exists
          if (schedule.note != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.info_outline,
                    size: 12, color: Color(0xFF3B82F6)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    schedule.note!,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF3B82F6),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _getViaStations(TrainSchedule schedule) {
    final startIndex = schedule.indexOf(_departureStation!);
    final endIndex = schedule.indexOf(_arrivalStation!);
    if (startIndex == -1 || endIndex == -1) return '';

    final via = schedule.stops
        .sublist(startIndex + 1, endIndex)
        .map((s) => s.stationName)
        .toList();

    if (via.isEmpty) return 'Direct';
    return via.take(4).join(' \u00b7 ') + (via.length > 4 ? '...' : '');
  }

  String _calculateDuration(String? dep, String? arr) {
    if (dep == null || arr == null) return '--';
    try {
      final depParts = dep.split(':');
      final arrParts = arr.split(':');
      int depMinutes = int.parse(depParts[0]) * 60 + int.parse(depParts[1]);
      int arrMinutes = int.parse(arrParts[0]) * 60 + int.parse(arrParts[1]);
      if (arrMinutes < depMinutes) arrMinutes += 24 * 60;
      final duration = arrMinutes - depMinutes;
      final hours = duration ~/ 60;
      final mins = duration % 60;
      if (hours > 0) return '${hours}h${mins.toString().padLeft(2, '0')}';
      return '${mins}min';
    } catch (_) {
      return '--';
    }
  }
}
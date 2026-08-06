import 'package:flutter/material.dart';

class TimetableWidget extends StatefulWidget {
  final String line;
  final ScrollController scrollController;

  const TimetableWidget(
      {super.key, required this.line, required this.scrollController});

  @override
  State<TimetableWidget> createState() => _TimetableWidgetState();
}

class _TimetableWidgetState extends State<TimetableWidget> {
  bool _isAllerSelected = true;

  // Horaires statiques par ligne et sens
  static const Map<String, Map<String, List<Map<String, String>>>> _timetables =
      {
    'banlieue': {
      'aller': [
        {'dep': '05:30', 'arr': '06:15', 'train': 'B-101', 'via': 'Hammam Lif'},
        {'dep': '06:00', 'arr': '06:45', 'train': 'B-103', 'via': 'Rades'},
        {'dep': '06:30', 'arr': '07:15', 'train': 'B-105', 'via': 'Hammam Lif'},
        {'dep': '07:00', 'arr': '07:45', 'train': 'B-107', 'via': 'Rades'},
        {'dep': '07:30', 'arr': '08:15', 'train': 'B-109', 'via': 'Hammam Lif'},
        {'dep': '08:00', 'arr': '08:45', 'train': 'B-111', 'via': 'Rades'},
        {'dep': '09:15', 'arr': '10:00', 'train': 'B-115', 'via': 'Hammam Lif'},
        {'dep': '10:30', 'arr': '11:15', 'train': 'B-119', 'via': 'Rades'},
        {'dep': '12:00', 'arr': '12:45', 'train': 'B-123', 'via': 'Hammam Lif'},
        {'dep': '14:00', 'arr': '14:45', 'train': 'B-127', 'via': 'Rades'},
        {'dep': '16:00', 'arr': '16:45', 'train': 'B-131', 'via': 'Hammam Lif'},
        {'dep': '17:30', 'arr': '18:15', 'train': 'B-135', 'via': 'Rades'},
        {'dep': '19:00', 'arr': '19:45', 'train': 'B-139', 'via': 'Hammam Lif'},
        {'dep': '21:00', 'arr': '21:45', 'train': 'B-143', 'via': 'Rades'},
      ],
      'retour': [
        {'dep': '05:45', 'arr': '06:30', 'train': 'B-102', 'via': 'Hammam Lif'},
        {'dep': '06:15', 'arr': '07:00', 'train': 'B-104', 'via': 'Rades'},
        {'dep': '06:45', 'arr': '07:30', 'train': 'B-106', 'via': 'Hammam Lif'},
        {'dep': '07:15', 'arr': '08:00', 'train': 'B-108', 'via': 'Rades'},
        {'dep': '07:45', 'arr': '08:30', 'train': 'B-110', 'via': 'Hammam Lif'},
        {'dep': '08:30', 'arr': '09:15', 'train': 'B-112', 'via': 'Rades'},
        {'dep': '09:45', 'arr': '10:30', 'train': 'B-116', 'via': 'Hammam Lif'},
        {'dep': '11:15', 'arr': '12:00', 'train': 'B-120', 'via': 'Rades'},
        {'dep': '13:00', 'arr': '13:45', 'train': 'B-124', 'via': 'Hammam Lif'},
        {'dep': '15:00', 'arr': '15:45', 'train': 'B-128', 'via': 'Rades'},
        {'dep': '17:00', 'arr': '17:45', 'train': 'B-132', 'via': 'Hammam Lif'},
        {'dep': '18:30', 'arr': '19:15', 'train': 'B-136', 'via': 'Rades'},
        {'dep': '20:00', 'arr': '20:45', 'train': 'B-140', 'via': 'Hammam Lif'},
        {'dep': '21:30', 'arr': '22:15', 'train': 'B-144', 'via': 'Rades'},
      ],
    },
    'gl-gabes': {
      'aller': [
        {
          'dep': '06:00',
          'arr': '12:30',
          'train': 'GL-5/01',
          'via': 'Sousse · Sfax'
        },
        {
          'dep': '08:30',
          'arr': '15:00',
          'train': 'GL-5/05',
          'via': 'Sousse · Sfax'
        },
        {
          'dep': '13:00',
          'arr': '19:30',
          'train': 'GL-5/09',
          'via': 'Sousse · Sfax'
        },
        {
          'dep': '18:00',
          'arr': '00:30+1',
          'train': 'GL-5/13',
          'via': 'Sousse · Sfax'
        },
      ],
      'retour': [
        {
          'dep': '05:30',
          'arr': '12:00',
          'train': 'GL-5/02',
          'via': 'Sfax · Sousse'
        },
        {
          'dep': '09:00',
          'arr': '15:30',
          'train': 'GL-5/06',
          'via': 'Sfax · Sousse'
        },
        {
          'dep': '14:00',
          'arr': '20:30',
          'train': 'GL-5/10',
          'via': 'Sfax · Sousse'
        },
        {
          'dep': '19:30',
          'arr': '02:00+1',
          'train': 'GL-5/14',
          'via': 'Sfax · Sousse'
        },
      ],
    },
    'gl-tozeur': {
      'aller': [
        {
          'dep': '07:00',
          'arr': '17:30',
          'train': 'GL-5/57',
          'via': 'Sousse · Sfax · Gafsa'
        },
        {
          'dep': '19:00',
          'arr': '05:30+1',
          'train': 'GL-5/59',
          'via': 'Sousse · Sfax · Gafsa'
        },
      ],
      'retour': [
        {
          'dep': '06:00',
          'arr': '16:30',
          'train': 'GL-5/58',
          'via': 'Gafsa · Sfax · Sousse'
        },
        {
          'dep': '18:00',
          'arr': '04:30+1',
          'train': 'GL-5/60',
          'via': 'Gafsa · Sfax · Sousse'
        },
      ],
    },
    'no-ghardimaou': {
      'aller': [
        {
          'dep': '06:30',
          'arr': '10:15',
          'train': 'NO-TM3',
          'via': 'Manouba · Béja'
        },
        {
          'dep': '11:00',
          'arr': '14:45',
          'train': 'NO-TM5',
          'via': 'Manouba · Béja'
        },
        {
          'dep': '17:00',
          'arr': '20:45',
          'train': 'NO-TM7',
          'via': 'Manouba · Béja'
        },
      ],
      'retour': [
        {
          'dep': '05:30',
          'arr': '09:15',
          'train': 'NO-TM4',
          'via': 'Béja · Manouba'
        },
        {
          'dep': '12:00',
          'arr': '15:45',
          'train': 'NO-TM6',
          'via': 'Béja · Manouba'
        },
        {
          'dep': '18:00',
          'arr': '21:45',
          'train': 'NO-TM8',
          'via': 'Béja · Manouba'
        },
      ],
    },
    'no-annaba': {
      'aller': [
        {
          'dep': '07:00',
          'arr': '14:30',
          'train': 'NO-TM1',
          'via': 'Béja · Jendouba'
        },
        {
          'dep': '19:00',
          'arr': '02:30+1',
          'train': 'NO-TM2',
          'via': 'Béja · Jendouba'
        },
      ],
      'retour': [
        {
          'dep': '06:00',
          'arr': '13:30',
          'train': 'NO-TM1R',
          'via': 'Souk Ahras · Jendouba'
        },
        {
          'dep': '17:00',
          'arr': '00:30+1',
          'train': 'NO-TM2R',
          'via': 'Souk Ahras · Jendouba'
        },
      ],
    },
    'biz': {
      'aller': [
        {
          'dep': '06:00',
          'arr': '08:15',
          'train': 'BIZ-01',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '08:00',
          'arr': '10:15',
          'train': 'BIZ-03',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '12:00',
          'arr': '14:15',
          'train': 'BIZ-05',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '16:00',
          'arr': '18:15',
          'train': 'BIZ-07',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '19:00',
          'arr': '21:15',
          'train': 'BIZ-09',
          'via': 'Manouba · Mateur'
        },
      ],
      'retour': [
        {
          'dep': '05:30',
          'arr': '07:45',
          'train': 'BIZ-02',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '07:30',
          'arr': '09:45',
          'train': 'BIZ-04',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '13:00',
          'arr': '15:15',
          'train': 'BIZ-06',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '17:00',
          'arr': '19:15',
          'train': 'BIZ-08',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '20:00',
          'arr': '22:15',
          'train': 'BIZ-10',
          'via': 'Mateur · Manouba'
        },
      ],
    },
  };

  List<Map<String, String>> get _currentSchedule {
    final lineData = _timetables[widget.line] ?? _timetables['banlieue']!;
    return lineData[_isAllerSelected ? 'aller' : 'retour'] ?? [];
  }

  String _getLineLabel() {
    switch (widget.line) {
      case 'banlieue':
        return 'Tunis ↔ Erriadh';
      case 'gl-gabes':
        return 'Tunis ↔ Gabès';
      case 'gl-tozeur':
        return 'Tunis ↔ Tozeur';
      case 'no-ghardimaou':
        return 'Tunis ↔ Ghardimaou';
      case 'no-annaba':
        return 'Tunis ↔ Annaba';
      case 'biz':
        return 'Tunis ↔ Bizerte';
      default:
        return '';
    }
  }

  bool _isNowOrSoon(String depTime) {
    final now = TimeOfDay.now();
    final parts = depTime.split(':');
    if (parts.length < 2) return false;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    final depMin = h * 60 + m;
    final nowMin = now.hour * 60 + now.minute;
    return depMin >= nowMin && depMin <= nowMin + 60;
  }

  @override
  Widget build(BuildContext context) {
    final schedule = _currentSchedule;

    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sélecteur de sens
          Row(
            children: [
              Expanded(child: _buildDirectionButton('SENS ALLER', true)),
              const SizedBox(width: 10),
              Expanded(child: _buildDirectionButton('SENS RETOUR', false)),
            ],
          ),
          const SizedBox(height: 16),

          // Ligne info
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Row(
              children: [
                const Icon(Icons.route, size: 16, color: Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                Text(
                  _getLineLabel(),
                  style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                Text(
                  '${schedule.length} trains',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Liste des trains
          if (schedule.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text('Aucun horaire disponible',
                    style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            for (final entry in schedule) _buildTimetableRow(entry),
        ],
      ),
    );
  }

  Widget _buildDirectionButton(String text, bool isAller) {
    final isActive = _isAllerSelected == isAller;
    return GestureDetector(
      onTap: () => setState(() => _isAllerSelected = isAller),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFF59E0B)
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive
                ? const Color(0xFFF59E0B)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimetableRow(Map<String, String> entry) {
    final isSoon = _isNowOrSoon(entry['dep']!);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isSoon
            ? const Color(0xFFF59E0B).withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSoon
              ? const Color(0xFFF59E0B).withValues(alpha: 0.4)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          // Numéro train
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isSoon
                  ? const Color(0xFFF59E0B).withValues(alpha: 0.2)
                  : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              entry['train']!,
              style: TextStyle(
                color: isSoon ? const Color(0xFFF59E0B) : Colors.grey,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Départ
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('DÉPART',
                  style: TextStyle(
                      color: Colors.grey, fontSize: 9, letterSpacing: 0.5)),
              Text(
                entry['dep']!,
                style: TextStyle(
                  color: isSoon ? const Color(0xFFF59E0B) : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                        child: Divider(color: Colors.white12, thickness: 1)),
                    const SizedBox(width: 6),
                    Text(
                      'via ${entry['via']}',
                      style: const TextStyle(color: Colors.grey, fontSize: 9),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                        child: Divider(color: Colors.white12, thickness: 1)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Arrivée
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('ARRIVÉE',
                  style: TextStyle(
                      color: Colors.grey, fontSize: 9, letterSpacing: 0.5)),
              Text(
                entry['arr']!,
                style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ],
          ),
          if (isSoon) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('Bientôt',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }
}

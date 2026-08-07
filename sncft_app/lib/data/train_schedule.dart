import '../models/station.dart';

class TrainStop {
  const TrainStop(this.stationName, this.time);

  final String stationName;
  final String time;
}

class TrainSchedule {
  const TrainSchedule({
    required this.number,
    required this.direction,
    required this.service,
    required this.stops,
    this.note,
  });

  final String number;
  final String direction;
  final String service;
  final List<TrainStop> stops;
  final String? note;

  TrainStop? stopFor(Station station) {
    for (final stop in stops) {
      if (_sameStation(stop.stationName, station.name)) {
        return stop;
      }
    }
    return null;
  }

  bool servesRoute(Station depart, Station arrivee) {
    final departIndex = _indexOf(depart);
    final arriveeIndex = _indexOf(arrivee);
    return departIndex != -1 && arriveeIndex != -1 && departIndex < arriveeIndex;
  }

  int _indexOf(Station station) {
    return stops.indexWhere((stop) => _sameStation(stop.stationName, station.name));
  }

  int indexOf(Station station) => _indexOf(station);
}

String normalizeStationName(String value) {
  final normalized = value
      .toLowerCase()
      .replaceAll(' ville', '')
      .replaceAll(' arrivee', '')
      .replaceAll(' depart', '')
      .replaceAll(RegExp(r'[^a-z0-9]'), '');

  switch (normalized) {
    case 'jedeida':
    case 'djedaida':
      return 'djedaida';
    case 'gardimaou':
    case 'ghardimaou':
      return 'gardimaou';
    case 'boriccdria':
    case 'boriccedria':
    case 'boricedria':
      return 'boriccdria';
    case 'hamaamlif':
      return 'hamaamlif';
    default:
      return normalized;
  }
}

bool _sameStation(String left, String right) {
  return normalizeStationName(left) == normalizeStationName(right);
}

// Grande Ligne (Tozeur, Gabes, Ghardimaou, Bizerte)
const List<TrainSchedule> grandeLigneSchedules = [
  TrainSchedule(
    number: '5/57',
    direction: 'Tunis -> Tozeur',
    service: 'DC',
    note: 'Circule tous les jours sauf les samedis et les veilles de fetes.',
    stops: [
      TrainStop('Tunis Ville', '07:35'),
      TrainStop('Hammam Lif', '08:02'),
      TrainStop('Grombalia', '08:25'),
      TrainStop('Bir Bou Regba', '08:43'),
      TrainStop('Bouficha', '08:58'),
      TrainStop('Enfidha', '09:13'),
      TrainStop('Kalaa Kebira', '09:40'),
      TrainStop('Sousse', '10:15'),
      TrainStop('Messadine', '10:34'),
      TrainStop('El Jem', '11:24'),
      TrainStop('Dokhane', '11:51'),
      TrainStop('Sfax', '13:00'),
      TrainStop('Mahares', '13:39'),
      TrainStop('Ghraiba', '14:00'),
      TrainStop('Makanassy', '14:59'),
      TrainStop('Sened', '15:35'),
      TrainStop('Gafsa', '16:30'),
      TrainStop('Metlaoui', '17:35'),
      TrainStop('El Ouediane', '18:18'),
      TrainStop('Tozeur', '18:30'),
    ],
  ),
  TrainSchedule(
    number: '5/73',
    direction: 'Tunis -> Gabes',
    service: 'DC',
    stops: [
      TrainStop('Tunis Ville', '13:05'),
      TrainStop('Grombalia', '13:54'),
      TrainStop('Bir Bou Regba', '14:11'),
      TrainStop('Enfidha', '14:38'),
      TrainStop('Kalaa Kebira', '15:05'),
      TrainStop('Kalaa Sghira', '15:13'),
      TrainStop('Messadine', '15:20'),
      TrainStop('Kerker', '15:49'),
      TrainStop('El Jem', '16:11'),
      TrainStop('La Hencha', '16:27'),
      TrainStop('Sakiet Ezzit', '16:52'),
      TrainStop('Sfax', '17:25'),
      TrainStop('Mahares', '18:00'),
      TrainStop('Ghraiba', '18:20'),
      TrainStop('Gabes', '19:36'),
    ],
  ),
  TrainSchedule(
    number: '5/12-79',
    direction: 'Tunis -> Sousse',
    service: 'DC',
    note: 'Circule tous les jours sauf les samedis et les veilles de fetes.',
    stops: [
      TrainStop('Tunis Ville', '15:45'),
      TrainStop('Hammam Lif', '16:11'),
      TrainStop('Grombalia', '16:34'),
      TrainStop('Bou Argoub', '16:42'),
      TrainStop('Bir Bou Regba', '16:53'),
      TrainStop('Bouficha', '17:09'),
      TrainStop('Enfidha', '17:25'),
      TrainStop('Kalaa Kebira', '17:54'),
      TrainStop('Kalaa Sghira', '18:02'),
      TrainStop('Sousse', '18:14'),
    ],
  ),
  TrainSchedule(
    number: '5/87',
    direction: 'Tunis -> Sfax',
    service: 'AUT',
    stops: [
      TrainStop('Tunis Ville', '17:20'),
      TrainStop('Hammam Lif', '17:46'),
      TrainStop('Bori Cedria', '17:55'),
      TrainStop('Grombalia', '18:08'),
      TrainStop('Bou Argoub', '18:16'),
      TrainStop('Bir Bou Regba', '18:27'),
      TrainStop('Enfidha', '18:56'),
      TrainStop('Kalaa Kebira', '19:23'),
      TrainStop('Kalaa Sghira', '19:31'),
      TrainStop('Sousse', '19:50'),
      TrainStop('Messadine', '20:08'),
      TrainStop('El Jem', '20:56'),
      TrainStop('Sakiet Ezzit', '21:36'),
      TrainStop('Sfax', '22:01'),
    ],
  ),
  TrainSchedule(
    number: '5/97',
    direction: 'Tunis -> Gabes',
    service: 'DC',
    stops: [
      TrainStop('Tunis Ville', '21:15'),
      TrainStop('Bir Bou Regba', '22:21'),
      TrainStop('Sousse', '23:45'),
      TrainStop('El Jem', '00:53'),
      TrainStop('Sfax', '02:15'),
      TrainStop('Mahares', '02:49'),
      TrainStop('Ghraiba', '03:09'),
      TrainStop('Gabes', '04:25'),
    ],
  ),
  TrainSchedule(
    number: '5/90',
    direction: 'Gabes -> Tunis',
    service: 'DC',
    stops: [
      TrainStop('Gabes', '00:05'),
      TrainStop('Ghraiba', '01:22'),
      TrainStop('Mahares', '01:42'),
      TrainStop('Sfax', '02:25'),
      TrainStop('El Jem', '03:30'),
      TrainStop('Sousse', '04:50'),
      TrainStop('Kalaa Sghira', '05:03'),
      TrainStop('Kalaa Kebira', '05:11'),
      TrainStop('Enfidha', '05:38'),
      TrainStop('Bouficha', '05:53'),
      TrainStop('Bir Bou Regba', '06:07'),
      TrainStop('Bou Argoub', '06:19'),
      TrainStop('Grombalia', '06:28'),
      TrainStop('Tunis Ville', '07:19'),
    ],
  ),
  TrainSchedule(
    number: '12/5-52',
    direction: 'Sousse -> Tunis',
    service: 'DC',
    note: 'Circule tous les jours sauf les dimanches et fetes.',
    stops: [
      TrainStop('Sousse', '05:10'),
      TrainStop('Kalaa Sghira', '05:23'),
      TrainStop('Kalaa Kebira', '05:32'),
      TrainStop('Enfidha', '06:01'),
      TrainStop('Bouficha', '06:18'),
      TrainStop('Bir Bou Regba', '06:34'),
      TrainStop('Bou Argoub', '06:46'),
      TrainStop('Grombalia', '06:54'),
      TrainStop('Bori Cedria', '07:08'),
      TrainStop('Tunis Ville', '07:44'),
    ],
  ),
  TrainSchedule(
    number: '5/58',
    direction: 'Sfax -> Tunis',
    service: 'AUT',
    note: 'Circule tous les jours sauf les samedis et les veilles de fetes.',
    stops: [
      TrainStop('Sfax', '04:50'),
      TrainStop('Sakiet Ezzit', '05:16'),
      TrainStop('La Hencha', '05:41'),
      TrainStop('El Jem', '05:57'),
      TrainStop('Messadine', '06:11'),
      TrainStop('Kerker', '06:19'),
      TrainStop('Sousse', '07:20'),
      TrainStop('Kalaa Sghira', '07:33'),
      TrainStop('Kalaa Kebira', '07:42'),
      TrainStop('Enfidha', '08:09'),
      TrainStop('Bir Bou Regba', '08:37'),
      TrainStop('Grombalia', '08:57'),
      TrainStop('Bori Cedria', '09:11'),
      TrainStop('Hammam Lif', '09:21'),
      TrainStop('Tunis Ville', '09:47'),
    ],
  ),
  TrainSchedule(
    number: '5/64',
    direction: 'Sfax -> Tunis',
    service: 'AUT',
    note: 'Circule les dimanches et fetes.',
    stops: [
      TrainStop('Sfax', '08:40'),
      TrainStop('El Jem', '09:45'),
      TrainStop('Sousse', '11:00'),
      TrainStop('Kalaa Kebira', '11:20'),
      TrainStop('Enfidha', '11:47'),
      TrainStop('Bir Bou Regba', '12:15'),
      TrainStop('Grombalia', '12:35'),
      TrainStop('Hammam Lif', '12:59'),
      TrainStop('Tunis Ville', '13:25'),
    ],
  ),
  TrainSchedule(
    number: '13/5-72',
    direction: 'Tozeur -> Tunis',
    service: 'DC',
    stops: [
      TrainStop('Tozeur', '06:00'),
      TrainStop('El Ouediane', '06:12'),
      TrainStop('Metlaoui', '07:20'),
      TrainStop('Gafsa', '08:00'),
      TrainStop('Sened', '08:47'),
      TrainStop('Makanassy', '09:20'),
      TrainStop('Ghraiba', '10:12'),
      TrainStop('Mahares', '10:32'),
      TrainStop('Sfax', '11:30'),
      TrainStop('Sakiet Ezzit', '11:55'),
      TrainStop('Dokhane', '12:09'),
      TrainStop('El Jem', '12:36'),
      TrainStop('Kerker', '12:58'),
      TrainStop('Messadine', '13:25'),
      TrainStop('Sousse', '14:00'),
      TrainStop('Kalaa Kebira', '14:21'),
      TrainStop('Enfidha', '14:49'),
      TrainStop('Bir Bou Regba', '15:17'),
      TrainStop('Grombalia', '15:37'),
      TrainStop('Hammam Lif', '16:01'),
      TrainStop('Tunis Ville', '16:27'),
    ],
  ),
  TrainSchedule(
    number: '5/76',
    direction: 'Gabes -> Tunis',
    service: 'DC',
    stops: [
      TrainStop('Gabes', '10:50'),
      TrainStop('Ghraiba', '12:08'),
      TrainStop('Mahares', '12:28'),
      TrainStop('Sfax', '13:25'),
      TrainStop('Dokhane', '14:04'),
      TrainStop('La Hencha', '14:16'),
      TrainStop('El Jem', '14:32'),
      TrainStop('Kerker', '14:54'),
      TrainStop('Messadine', '15:21'),
      TrainStop('Sousse', '15:55'),
      TrainStop('Bir Bou Regba', '17:08'),
      TrainStop('Grombalia', '17:28'),
      TrainStop('Hammam Lif', '17:51'),
      TrainStop('Tunis Ville', '18:17'),
    ],
  ),
  TrainSchedule(
    number: '7',
    direction: 'Tunis -> Ghardimaou',
    service: 'AUT',
    note: 'Circule uniquement les lundis, mercredis et vendredis.',
    stops: [
      TrainStop('Tunis Ville', '06:35'),
      TrainStop('Manouba', '06:55'),
      TrainStop('Djedaida', '07:17'),
      TrainStop('Tebourba', '07:31'),
      TrainStop('Borj Toum', '07:53'),
      TrainStop('Mejez El Bab', '08:09'),
      TrainStop('Oued Zarga', '08:28'),
      TrainStop("Sidi M'himech", '08:48'),
      TrainStop('Beja', '09:04'),
      TrainStop('Mastouta', '09:17'),
      TrainStop("Sidi S'mail", '09:26'),
      TrainStop('Bou Salem', '09:42'),
      TrainStop('Ben Bechir', '09:55'),
      TrainStop('Jendouba', '10:08'),
      TrainStop('Oued Meliz', '10:28'),
      TrainStop('Gardimaou', '10:36'),
    ],
  ),
  TrainSchedule(
    number: 'TM1-A',
    direction: 'Tunis -> Annaba',
    service: 'DC',
    stops: [
      TrainStop('Tunis Ville', '08:25'),
      TrainStop('Beja', '10:43'),
      TrainStop('Jendouba', '11:38'),
      TrainStop('Gardimaou', '12:03'),
      TrainStop('Souk Ahras', '14:47'),
      TrainStop('Annaba', '18:20'),
    ],
  ),
  TrainSchedule(
    number: '13',
    direction: 'Tunis -> Ghardimaou',
    service: 'DC',
    stops: [
      TrainStop('Tunis Ville', '13:05'),
      TrainStop('Manouba', '13:24'),
      TrainStop('Djedaida', '13:46'),
      TrainStop('Tebourba', '13:58'),
      TrainStop('Borj Toum', '14:20'),
      TrainStop('Mejez El Bab', '14:36'),
      TrainStop('Oued Zarga', '14:55'),
      TrainStop("Sidi M'himech", '15:15'),
      TrainStop('Beja', '15:31'),
      TrainStop('Mastouta', '15:44'),
      TrainStop("Sidi S'mail", '15:56'),
      TrainStop('Bou Salem', '16:12'),
      TrainStop('Ben Bechir', '16:25'),
      TrainStop('Jendouba', '16:38'),
      TrainStop('Oued Meliz', '16:58'),
      TrainStop('Gardimaou', '17:06'),
    ],
  ),
  TrainSchedule(
    number: '17',
    direction: 'Tunis -> Ghardimaou',
    service: 'DC',
    stops: [
      TrainStop('Tunis Ville', '17:15'),
      TrainStop('Manouba', '17:36'),
      TrainStop('Djedaida', '17:59'),
      TrainStop('Tebourba', '18:11'),
      TrainStop('Borj Toum', '18:33'),
      TrainStop('Mejez El Bab', '18:49'),
      TrainStop('Oued Zarga', '19:08'),
      TrainStop("Sidi M'himech", '19:28'),
      TrainStop('Beja', '19:44'),
      TrainStop('Mastouta', '19:57'),
      TrainStop("Sidi S'mail", '20:06'),
      TrainStop('Bou Salem', '20:22'),
      TrainStop('Ben Bechir', '20:35'),
      TrainStop('Jendouba', '20:48'),
      TrainStop('Oued Meliz', '21:08'),
      TrainStop('Gardimaou', '21:16'),
    ],
  ),
  TrainSchedule(
    number: '8',
    direction: 'Ghardimaou -> Tunis',
    service: 'DC',
    note: 'Circule uniquement les lundis, jeudis et dimanches.',
    stops: [
      TrainStop('Gardimaou', '04:25'),
      TrainStop('Oued Meliz', '04:34'),
      TrainStop('Jendouba', '04:55'),
      TrainStop('Ben Bechir', '05:07'),
      TrainStop('Bou Salem', '05:21'),
      TrainStop("Sidi S'mail", '05:36'),
      TrainStop('Mastouta', '05:45'),
      TrainStop('Beja', '05:59'),
      TrainStop("Sidi M'himech", '06:15'),
      TrainStop('Oued Zarga', '06:34'),
      TrainStop('Mejez El Bab', '06:52'),
      TrainStop('Borj Toum', '07:08'),
      TrainStop('Tebourba', '07:30'),
      TrainStop('Djedaida', '07:41'),
      TrainStop('Manouba', '08:02'),
      TrainStop('Tunis Ville', '08:19'),
    ],
  ),
  TrainSchedule(
    number: '12',
    direction: 'Ghardimaou -> Tunis',
    service: 'DC',
    stops: [
      TrainStop('Gardimaou', '08:45'),
      TrainStop('Oued Meliz', '08:54'),
      TrainStop('Jendouba', '09:14'),
      TrainStop('Ben Bechir', '09:26'),
      TrainStop('Bou Salem', '09:41'),
      TrainStop("Sidi S'mail", '09:55'),
      TrainStop('Mastouta', '10:03'),
      TrainStop('Beja', '10:15'),
      TrainStop("Sidi M'himech", '10:30'),
      TrainStop('Oued Zarga', '10:49'),
      TrainStop('Mejez El Bab', '11:07'),
      TrainStop('Borj Toum', '11:23'),
      TrainStop('Tebourba', '11:45'),
      TrainStop('Djedaida', '11:59'),
      TrainStop('Manouba', '12:20'),
      TrainStop('Tunis Ville', '12:40'),
    ],
  ),
  TrainSchedule(
    number: '14',
    direction: 'Ghardimaou -> Tunis',
    service: 'AUT',
    stops: [
      TrainStop('Gardimaou', '13:25'),
      TrainStop('Oued Meliz', '13:34'),
      TrainStop('Jendouba', '13:54'),
      TrainStop('Ben Bechir', '14:06'),
      TrainStop('Bou Salem', '14:20'),
      TrainStop("Sidi S'mail", '14:35'),
      TrainStop('Mastouta', '14:44'),
      TrainStop('Beja', '14:58'),
      TrainStop("Sidi M'himech", '15:16'),
      TrainStop('Oued Zarga', '15:35'),
      TrainStop('Mejez El Bab', '15:53'),
      TrainStop('Tebourba', '16:29'),
      TrainStop('Djedaida', '16:41'),
      TrainStop('Manouba', '17:01'),
      TrainStop('Tunis Ville', '17:20'),
    ],
  ),
  TrainSchedule(
    number: 'TM2-B',
    direction: 'Annaba -> Tunis',
    service: 'DC',
    stops: [
      TrainStop('Annaba', '09:00'),
      TrainStop('Souk Ahras', '12:10'),
      TrainStop('Gardimaou', '14:50'),
      TrainStop('Jendouba', '15:19'),
      TrainStop('Beja', '16:17'),
      TrainStop('Tunis Ville', '18:38'),
    ],
  ),
  TrainSchedule(
    number: '1/19-C',
    direction: 'Tunis -> Bizerte',
    service: 'DC',
    note: 'Ce train circule les samedis, dimanches et fetes.',
    stops: [
      TrainStop('Tunis Ville', '16:45'),
      TrainStop('Manouba', '17:05'),
      TrainStop('Djedaida', '17:27'),
      TrainStop('Chaouat', '17:36'),
      TrainStop('Sidi Othman Ain Ghelal', '17:48'),
      TrainStop('Mateur', '18:07'),
      TrainStop('Tinja', '18:30'),
      TrainStop('La Pecherie', '18:55'),
      TrainStop('Bizerte', '19:28'),
    ],
  ),
  TrainSchedule(
    number: '1/25-D',
    direction: 'Tunis -> Bizerte',
    service: 'DC',
    note: 'Ce train circule lundi a vendredi non feries.',
    stops: [
      TrainStop('Tunis Ville', '18:05'),
      TrainStop('Manouba', '18:27'),
      TrainStop('Djedaida', '18:51'),
      TrainStop('Chaouat', '19:00'),
      TrainStop('Sidi Othman Ain Ghelal', '19:12'),
      TrainStop('Mateur', '19:31'),
      TrainStop('Tinja', '19:54'),
      TrainStop('La Pecherie', '20:19'),
      TrainStop('Bizerte', '20:52'),
    ],
  ),
  TrainSchedule(
    number: '1/4-A',
    direction: 'Bizerte -> Tunis',
    service: 'DC',
    note: 'Ce train circule tous les jours sauf dimanches et fetes.',
    stops: [
      TrainStop('Bizerte', '05:00'),
      TrainStop('La Pecherie', '05:09'),
      TrainStop('Tinja', '05:35'),
      TrainStop('Mateur', '06:03'),
      TrainStop('Sidi Othman Ain Ghelal', '06:30'),
      TrainStop('Chaouat', '06:51'),
      TrainStop('Djedaida', '07:05'),
      TrainStop('Manouba', '07:16'),
      TrainStop('Tunis Ville', '07:53'),
    ],
  ),
  TrainSchedule(
    number: '1/10-B',
    direction: 'Bizerte -> Tunis',
    service: 'DC',
    note: 'Ce train circule tous les dimanches et fetes.',
    stops: [
      TrainStop('Bizerte', '07:30'),
      TrainStop('La Pecherie', '07:39'),
      TrainStop('Tinja', '08:05'),
      TrainStop('Mateur', '08:33'),
      TrainStop('Sidi Othman Ain Ghelal', '08:58'),
      TrainStop('Chaouat', '09:19'),
      TrainStop('Djedaida', '09:34'),
      TrainStop('Manouba', '09:45'),
      TrainStop('Tunis Ville', '10:24'),
    ],
  ),
];
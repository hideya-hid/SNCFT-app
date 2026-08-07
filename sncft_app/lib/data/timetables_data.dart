class TrainTrip {
  final String trainNumber;
  final String line; // 'banlieue', 'gl-tozeur', 'gl-gabes', 'no-annaba', 'no-ghardimaou', 'biz', 'nabeul'
  final String direction; // 'aller' or 'retour'
  final String via;
  final Map<String, String> stops; // Station Name -> Time

  const TrainTrip({
    required this.trainNumber,
    required this.line,
    required this.direction,
    required this.via,
    required this.stops,
  });

  String get depTime => stops.values.first;
  String get arrTime => stops.values.last;
}

class TimetablesData {
  static const List<TrainTrip> trips = [
    // === GRANDES LIGNES SUD (ALLER) ===
    TrainTrip(
      trainNumber: '5-13/57',
      line: 'gl-tozeur',
      direction: 'aller',
      via: 'Hammam Lif · Sousse · Sfax · Gafsa',
      stops: {
        'Tunis Ville': '07:25',
        'Hammam Lif': '07:55',
        'Grombalia': '08:19',
        'Bir Bou Regba': '08:38',
        'Bouficha': '08:53',
        'Enfidha': '09:08',
        'Kalaâ Kébira': '09:35',
        'Sousse': '09:56',
        'Messadine': '10:30',
        'El Jem': '11:22',
        'Sfax': '12:31',
        'Maharès': '13:39',
        'Ghraiba': '14:00',
        'Maknassy': '14:59',
        'Sened': '15:35',
        'Gafsa': '16:30',
        'Metlaoui': '17:35',
        'El Ouediene': '18:18',
        'Tozeur': '18:30',
      },
    ),
    TrainTrip(
      trainNumber: '5/73',
      line: 'gl-gabes',
      direction: 'aller',
      via: 'Sousse · Sfax · Maharès',
      stops: {
        'Tunis Ville': '13:05',
        'Grombalia': '13:56',
        'Bir Bou Regba': '14:13',
        'Bouficha': '14:27',
        'Enfidha': '14:41',
        'Kalaâ Kébira': '15:08',
        'Kalaâ Séghira': '15:16',
        'Messadine': '15:23',
        'Kerker': '15:50',
        'El Jem': '16:12',
        'La Hencha': '16:28',
        'Sakiet Ezzit': '16:53',
        'Sfax': '17:17',
        'Maharès': '18:00',
        'Ghraiba': '18:20',
        'Gabès': '19:36',
      },
    ),
    TrainTrip(
      trainNumber: '5-22/77',
      line: 'gl-gabes',
      direction: 'aller',
      via: 'Sousse · Monastir',
      stops: {
        'Tunis Ville': '14:45',
        'Grombalia': '15:36',
        'Bir Bou Regba': '15:54',
        'Enfidha': '16:22',
        'Kalaâ Séghira': '16:56',
        'Sousse': '17:08',
        'Messadine': '17:36',
        'Monastir': '18:15',
        'Mahdia': '19:21',
      },
    ),
    TrainTrip(
      trainNumber: '5-12/79 (A)',
      line: 'gl-gabes',
      direction: 'aller',
      via: 'Hammam Lif · Enfidha',
      stops: {
        'Tunis Ville': '15:15',
        'Hammam Lif': '15:45',
        'Grombalia': '16:09',
        'Bouargoub': '16:18',
        'Bir Bou Regba': '16:29',
        'Bouficha': '16:46',
        'Enfidha': '17:03',
        'Kalaâ Kébira': '17:33',
        'Kalaâ Séghira': '17:42',
        'Sousse': '17:54',
      },
    ),
    TrainTrip(
      trainNumber: '5/87',
      line: 'gl-gabes',
      direction: 'aller',
      via: 'Sousse · El Jem',
      stops: {
        'Tunis Ville': '17:20',
        'Hammam Lif': '17:50',
        'Borj Cédria': '18:01',
        'Grombalia': '18:14',
        'Bouargoub': '18:23',
        'Bir Bou Regba': '18:34',
        'Bouficha': '18:49',
        'Enfidha': '19:06',
        'Kalaâ Kébira': '19:34',
        'Kalaâ Séghira': '19:43',
        'Sousse': '19:55',
        'Messadine': '20:23',
        'El Jem': '21:13',
        'Sakiet Ezzit': '21:53',
        'Sfax': '22:18',
      },
    ),
    TrainTrip(
      trainNumber: '5/97',
      line: 'gl-gabes',
      direction: 'aller',
      via: 'Sousse · Sfax',
      stops: {
        'Tunis Ville': '21:15',
        'Bir Bou Regba': '22:24',
        'Sousse': '23:36',
        'El Jem': '00:58',
        'Sfax': '01:57',
        'Maharès': '02:49',
        'Ghraiba': '03:09',
        'Gabès': '04:25',
      },
    ),

    // === GRANDES LIGNES SUD (RETOUR) ===
    TrainTrip(
      trainNumber: '5/90',
      line: 'gl-gabes',
      direction: 'retour',
      via: 'Sfax · Sousse',
      stops: {
        'Gabès': '00:05',
        'Ghraiba': '01:22',
        'Maharès': '01:42',
        'Sfax': '02:16',
        'El Jem': '03:30',
        'Sousse': '04:37',
        'Kalaâ Séghira': '05:03',
        'Kalaâ Kébira': '05:12',
        'Enfidha': '05:40',
        'Bouficha': '05:55',
        'Bir Bou Regba': '06:09',
        'Bouargoub': '06:21',
        'Grombalia': '06:30',
        'Tunis Ville': '07:22',
      },
    ),
    TrainTrip(
      trainNumber: '12-5/52 (B)',
      line: 'gl-gabes',
      direction: 'retour',
      via: 'Enfidha · Grombalia',
      stops: {
        'Sousse': '05:10',
        'Kalaâ Séghira': '05:23',
        'Kalaâ Kébira': '05:32',
        'Enfidha': '06:01',
        'Bouficha': '06:18',
        'Bir Bou Regba': '06:34',
        'Bouargoub': '06:46',
        'Grombalia': '06:54',
        'Borj Cédria': '07:08',
        'Tunis Ville': '07:44',
      },
    ),
    TrainTrip(
      trainNumber: '22-5/54',
      line: 'gl-gabes',
      direction: 'retour',
      via: 'Monastir · Sousse',
      stops: {
        'Mahdia': '04:45',
        'Monastir': '06:00',
        'Messadine': '06:28',
        'Kalaâ Séghira': '06:36',
        'Kalaâ Kébira': '06:45',
        'Enfidha': '07:12',
        'Bir Bou Regba': '07:39',
        'Bouargoub': '07:50',
        'Grombalia': '07:59',
        'Borj Cédria': '08:13',
        'Tunis Ville': '08:51',
      },
    ),
    TrainTrip(
      trainNumber: '5/58',
      line: 'gl-gabes',
      direction: 'retour',
      via: 'El Jem · Sousse',
      stops: {
        'Sfax': '05:15',
        'Sakiet Ezzit': '05:41',
        'La Hencha': '06:06',
        'El Jem': '06:22',
        'Kerker': '06:44',
        'Messadine': '07:12',
        'Sousse': '07:31',
        'Kalaâ Séghira': '07:58',
        'Kalaâ Kébira': '08:06',
        'Enfidha': '08:33',
        'Bir Bou Regba': '09:01',
        'Grombalia': '09:19',
        'Borj Cédria': '09:33',
        'Hammam Lif': '09:43',
        'Tunis Ville': '10:09',
      },
    ),
    TrainTrip(
      trainNumber: '13-5/72',
      line: 'gl-tozeur',
      direction: 'retour',
      via: 'Gafsa · Sfax · Sousse',
      stops: {
        'Tozeur': '06:00',
        'El Ouediene': '06:12',
        'Metlaoui': '07:20',
        'Gafsa': '08:00',
        'Sened': '08:47',
        'Maknassy': '09:20',
        'Ghraiba': '10:12',
        'Maharès': '10:32',
        'Sfax': '11:05',
        'Sakiet Ezzit': '11:55',
        'El Jem': '12:35',
        'Kerker': '12:57',
        'Messadine': '13:25',
        'Sousse': '13:45',
        'Kalaâ Kébira': '14:22',
        'Enfidha': '14:50',
        'Bir Bou Regba': '15:18',
        'Grombalia': '15:38',
        'Hammam Lif': '16:03',
        'Tunis Ville': '16:31',
      },
    ),
    TrainTrip(
      trainNumber: '5/76',
      line: 'gl-gabes',
      direction: 'retour',
      via: 'Sfax · El Jem · Sousse',
      stops: {
        'Gabès': '10:50',
        'Ghraiba': '12:08',
        'Maharès': '12:28',
        'Sfax': '13:02',
        'La Hencha': '14:16',
        'El Jem': '14:32',
        'Kerker': '14:54',
        'Messadine': '15:22',
        'Sousse': '15:40',
        'Bir Bou Regba': '17:08',
        'Grombalia': '17:28',
        'Hammam Lif': '17:51',
        'Tunis Ville': '18:20',
      },
    ),

    // === TUNIS - NABEUL (ALLER) ===
    TrainTrip(
      trainNumber: '805',
      line: 'nabeul',
      direction: 'aller',
      via: 'Grombalia · Hammamet',
      stops: {
        'Tunis Ville': '06:15',
        'Borj Cédria': '06:19',
        'Fondouk Jedid': '06:23',
        'Khanguet': '06:29',
        'Grombalia': '06:33',
        'Turki': '06:39',
        'Bouargoub': '06:48',
        'Hammamet': '06:53',
        'M\'Razga': '07:02',
        'Omar Khayem': '07:05',
        'Nabeul': '07:14',
      },
    ),
    TrainTrip(
      trainNumber: '5-10/75',
      line: 'nabeul',
      direction: 'aller',
      via: 'Grombalia · Hammamet',
      stops: {
        'Tunis Ville': '13:50',
        'Borj Cédria': '14:28',
        'Fondouk Jedid': '14:33',
        'Khanguet': '14:39',
        'Grombalia': '14:45',
        'Turki': '14:51',
        'Belli': '14:56',
        'Bouargoub': '15:06',
        'Hammamet': '15:13',
        'M\'Razga': '15:21',
        'Omar Khayem': '15:24',
        'Nabeul': '15:34',
      },
    ),
    TrainTrip(
      trainNumber: '817',
      line: 'nabeul',
      direction: 'aller',
      via: 'Grombalia · Hammamet',
      stops: {
        'Tunis Ville': '18:20',
        'Borj Cédria': '18:24',
        'Fondouk Jedid': '18:28',
        'Khanguet': '18:34',
        'Grombalia': '18:38',
        'Turki': '18:44',
        'Bouargoub': '18:53',
        'Hammamet': '18:58',
        'M\'Razga': '19:07',
        'Omar Khayem': '19:10',
        'Nabeul': '19:19',
      },
    ),

    // === NABEUL - TUNIS (RETOUR) ===
    TrainTrip(
      trainNumber: '802',
      line: 'nabeul',
      direction: 'retour',
      via: 'Hammamet · Grombalia',
      stops: {
        'Nabeul': '05:05',
        'Omar Khayem': '05:14',
        'M\'Razga': '05:17',
        'Hammamet': '05:25',
        'Bouargoub': '05:33',
        'Belli': '05:43',
        'Turki': '05:47',
        'Grombalia': '05:50',
        'Khanguet': '05:54',
        'Fondouk Jedid': '05:58',
        'Borj Cédria': '06:03',
        'Tunis Ville': '06:08',
      },
    ),
    TrainTrip(
      trainNumber: '10-5/56',
      line: 'nabeul',
      direction: 'retour',
      via: 'Hammamet · Grombalia',
      stops: {
        'Nabeul': '07:35',
        'Omar Khayem': '07:45',
        'M\'Razga': '07:48',
        'Hammamet': '07:56',
        'Bouargoub': '08:04',
        'Belli': '08:15',
        'Turki': '08:21',
        'Grombalia': '08:25',
        'Khanguet': '08:29',
        'Fondouk Jedid': '08:34',
        'Borj Cédria': '08:42',
        'Tunis Ville': '09:19',
      },
    ),
    TrainTrip(
      trainNumber: '816',
      line: 'nabeul',
      direction: 'retour',
      via: 'Hammamet · Grombalia',
      stops: {
        'Nabeul': '16:20',
        'Omar Khayem': '16:29',
        'M\'Razga': '16:32',
        'Hammamet': '16:40',
        'Bouargoub': '16:48',
        'Belli': '16:58',
        'Turki': '17:02',
        'Grombalia': '17:05',
        'Khanguet': '17:09',
        'Fondouk Jedid': '17:13',
        'Borj Cédria': '17:18',
        'Tunis Ville': '17:23',
      },
    ),

    // === TUNIS - GHARDIMAOU (ALLER) ===
    TrainTrip(
      trainNumber: '7',
      line: 'no-ghardimaou',
      direction: 'aller',
      via: 'Béja · Jendouba',
      stops: {
        'Tunis Ville': '06:25',
        'Manouba': '06:43',
        'Jedeida': '07:05',
        'Tebourba': '07:22',
        'Borj Toum': '07:44',
        'Mejez El Bab': '08:00',
        'Oued Zarga': '08:19',
        'Sidi M\'himech': '08:39',
        'Beja': '08:54',
        'Mastouta': '09:07',
        'Sidi S\'mail': '09:16',
        'Bou Salem': '09:32',
        'Ben Bechir': '09:45',
        'Jendouba': '09:58',
        'Oued Meliz': '10:18',
        'Ghardimaou': '10:26',
      },
    ),
    TrainTrip(
      trainNumber: 'TM1(A)',
      line: 'no-annaba',
      direction: 'aller',
      via: 'Béja · Ghardimaou · Annaba',
      stops: {
        'Tunis Ville': '08:25',
        'Beja': '10:39',
        'Jendouba': '11:36',
        'Ghardimaou': '12:03',
        'Souk Ahras': '14:47',
        'Annaba': '18:20',
      },
    ),
    TrainTrip(
      trainNumber: '13',
      line: 'no-ghardimaou',
      direction: 'aller',
      via: 'Béja · Jendouba',
      stops: {
        'Tunis Ville': '13:00',
        'Manouba': '13:19',
        'Jedeida': '13:40',
        'Tebourba': '13:53',
        'Borj Toum': '14:16',
        'Mejez El Bab': '14:35',
        'Oued Zarga': '14:54',
        'Sidi M\'himech': '15:14',
        'Beja': '15:30',
        'Mastouta': '15:43',
        'Sidi S\'mail': '15:56',
        'Bou Salem': '16:12',
        'Ben Bechir': '16:25',
        'Jendouba': '16:38',
        'Oued Meliz': '16:58',
        'Ghardimaou': '17:06',
      },
    ),
    TrainTrip(
      trainNumber: '17',
      line: 'no-ghardimaou',
      direction: 'aller',
      via: 'Béja · Jendouba',
      stops: {
        'Tunis Ville': '16:45',
        'Manouba': '17:04',
        'Jedeida': '17:28',
        'Tebourba': '17:41',
        'Borj Toum': '18:03',
        'Mejez El Bab': '18:19',
        'Oued Zarga': '18:38',
        'Sidi M\'himech': '18:58',
        'Beja': '19:14',
        'Mastouta': '19:27',
        'Sidi S\'mail': '19:36',
        'Bou Salem': '19:52',
        'Ben Bechir': '20:05',
        'Jendouba': '20:18',
        'Oued Meliz': '20:38',
        'Ghardimaou': '20:46',
      },
    ),

    // === GHARDIMAOU - TUNIS (RETOUR) ===
    TrainTrip(
      trainNumber: '8',
      line: 'no-ghardimaou',
      direction: 'retour',
      via: 'Jendouba · Béja',
      stops: {
        'Ghardimaou': '04:25',
        'Oued Meliz': '04:34',
        'Jendouba': '04:53',
        'Ben Bechir': '05:05',
        'Bou Salem': '05:18',
        'Sidi S\'mail': '05:33',
        'Mastouta': '05:42',
        'Beja': '05:56',
        'Sidi M\'himech': '06:12',
        'Oued Zarga': '06:29',
        'Mejez El Bab': '06:46',
        'Borj Toum': '07:01',
        'Tebourba': '07:21',
        'Jedeida': '07:35',
        'Manouba': '07:58',
        'Tunis Ville': '08:17',
      },
    ),
    TrainTrip(
      trainNumber: '12',
      line: 'no-ghardimaou',
      direction: 'retour',
      via: 'Jendouba · Béja',
      stops: {
        'Ghardimaou': '08:35',
        'Oued Meliz': '08:44',
        'Jendouba': '09:05',
        'Ben Bechir': '09:17',
        'Bou Salem': '09:31',
        'Sidi S\'mail': '09:46',
        'Mastouta': '09:55',
        'Beja': '10:08',
        'Sidi M\'himech': '10:26',
        'Oued Zarga': '10:45',
        'Mejez El Bab': '11:03',
        'Borj Toum': '11:19',
        'Tunis Ville': '12:40',
      },
    ),
    TrainTrip(
      trainNumber: '14',
      line: 'no-ghardimaou',
      direction: 'retour',
      via: 'Jendouba · Béja',
      stops: {
        'Ghardimaou': '12:10',
        'Oued Meliz': '12:19',
        'Jendouba': '12:40',
        'Ben Bechir': '12:52',
        'Bou Salem': '13:05',
        'Sidi S\'mail': '13:20',
        'Mastouta': '13:29',
        'Beja': '13:42',
        'Sidi M\'himech': '13:58',
        'Oued Zarga': '14:16',
        'Mejez El Bab': '14:33',
        'Tebourba': '15:09',
        'Jedeida': '15:20',
        'Manouba': '15:44',
        'Tunis Ville': '16:04',
      },
    ),
    TrainTrip(
      trainNumber: 'TM2(B)',
      line: 'no-annaba',
      direction: 'retour',
      via: 'Souk Ahras · Ghardimaou · Béja',
      stops: {
        'Annaba': '09:00',
        'Souk Ahras': '12:10',
        'Ghardimaou': '14:50',
        'Jendouba': '15:18',
        'Beja': '16:17',
        'Tunis Ville': '18:30',
      },
    ),

    // === TUNIS - BIZERTE ===
    TrainTrip(
      trainNumber: '1/19',
      line: 'biz',
      direction: 'aller',
      via: 'Jedeida · Mateur',
      stops: {
        'Tunis Ville': '15:15',
        'Jedeida': '15:38',
        'Sidi Othman': '16:00',
        'Chaouat': '16:09',
        'Ain Ghelal': '16:21',
        'Mateur': '16:40',
        'Tinja': '17:03',
        'La Pecherie': '17:28',
        'Bizerte': '17:53',
      },
    ),
    TrainTrip(
      trainNumber: '1/4 (A)',
      line: 'biz',
      direction: 'retour',
      via: 'Mateur · Jedeida',
      stops: {
        'Bizerte': '05:00',
        'La Pecherie': '05:09',
        'Tinja': '05:34',
        'Mateur': '06:02',
        'Ain Ghelal': '06:28',
        'Sidi Othman': '06:48',
        'Chaouat': '07:02',
        'Jedeida': '07:13',
        'Manouba': '07:34',
        'Tunis Ville': '07:53',
      },
    ),
    TrainTrip(
      trainNumber: '1/10 (B)',
      line: 'biz',
      direction: 'retour',
      via: 'Mateur · Jedeida',
      stops: {
        'Bizerte': '06:50',
        'La Pecherie': '06:59',
        'Tinja': '07:24',
        'Mateur': '07:52',
        'Ain Ghelal': '08:18',
        'Sidi Othman': '08:38',
        'Chaouat': '08:52',
        'Jedeida': '09:04',
        'Manouba': '09:26',
        'Tunis Ville': '09:45',
      },
    ),

    // === BANLIEUE SUD ===
    TrainTrip(trainNumber: 'B-101', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '05:30', 'Erriadh': '06:15'}),
    TrainTrip(trainNumber: 'B-103', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '06:00', 'Erriadh': '06:45'}),
    TrainTrip(trainNumber: 'B-105', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '06:30', 'Erriadh': '07:15'}),
    TrainTrip(trainNumber: 'B-107', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '07:00', 'Erriadh': '07:45'}),
    TrainTrip(trainNumber: 'B-109', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '07:30', 'Erriadh': '08:15'}),
    TrainTrip(trainNumber: 'B-111', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '08:00', 'Erriadh': '08:45'}),
    TrainTrip(trainNumber: 'B-115', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '09:15', 'Erriadh': '10:00'}),
    TrainTrip(trainNumber: 'B-119', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '10:30', 'Erriadh': '11:15'}),
    TrainTrip(trainNumber: 'B-123', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '12:00', 'Erriadh': '12:45'}),
    TrainTrip(trainNumber: 'B-127', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '14:00', 'Erriadh': '14:45'}),
    TrainTrip(trainNumber: 'B-131', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '16:00', 'Erriadh': '16:45'}),
    TrainTrip(trainNumber: 'B-135', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '17:30', 'Erriadh': '18:15'}),
    TrainTrip(trainNumber: 'B-139', line: 'banlieue', direction: 'aller', via: 'Hammam Lif', stops: {'Tunis Ville': '19:00', 'Erriadh': '19:45'}),
    TrainTrip(trainNumber: 'B-143', line: 'banlieue', direction: 'aller', via: 'Rades', stops: {'Tunis Ville': '21:00', 'Erriadh': '21:45'}),

    TrainTrip(trainNumber: 'B-102', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '05:45', 'Tunis Ville': '06:30'}),
    TrainTrip(trainNumber: 'B-104', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '06:15', 'Tunis Ville': '07:00'}),
    TrainTrip(trainNumber: 'B-106', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '06:45', 'Tunis Ville': '07:30'}),
    TrainTrip(trainNumber: 'B-108', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '07:15', 'Tunis Ville': '08:00'}),
    TrainTrip(trainNumber: 'B-110', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '07:45', 'Tunis Ville': '08:30'}),
    TrainTrip(trainNumber: 'B-112', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '08:30', 'Tunis Ville': '09:15'}),
    TrainTrip(trainNumber: 'B-116', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '09:45', 'Tunis Ville': '10:30'}),
    TrainTrip(trainNumber: 'B-120', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '11:15', 'Tunis Ville': '12:00'}),
    TrainTrip(trainNumber: 'B-124', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '13:00', 'Tunis Ville': '13:45'}),
    TrainTrip(trainNumber: 'B-128', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '15:00', 'Tunis Ville': '15:45'}),
    TrainTrip(trainNumber: 'B-132', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '17:00', 'Tunis Ville': '17:45'}),
    TrainTrip(trainNumber: 'B-136', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '18:30', 'Tunis Ville': '19:15'}),
    TrainTrip(trainNumber: 'B-140', line: 'banlieue', direction: 'retour', via: 'Hammam Lif', stops: {'Erriadh': '20:00', 'Tunis Ville': '20:45'}),
    TrainTrip(trainNumber: 'B-144', line: 'banlieue', direction: 'retour', via: 'Rades', stops: {'Erriadh': '21:30', 'Tunis Ville': '22:15'}),
  ];

  static List<Map<String, String>> getLineSchedule(String lineKey, bool isAller) {
    final dir = isAller ? 'aller' : 'retour';
    return trips
        .where((t) => t.line == lineKey && t.direction == dir)
        .map((t) => {
              'dep': t.depTime,
              'arr': t.arrTime,
              'train': t.trainNumber,
              'via': t.via,
            })
        .toList();
  }

  static List<Map<String, String>> getStationSchedule(String stationName, String lineKey) {
    final List<Map<String, String>> results = [];
    
    for (final trip in trips) {
      final stopTime = _findStopTimeIgnoreCase(trip.stops, stationName);
      if (stopTime != null) {
        bool isCompatible = false;
        if (lineKey == 'banlieue' && trip.line == 'banlieue') isCompatible = true;
        if (lineKey == 'biz' && trip.line == 'biz') isCompatible = true;
        if (lineKey == 'nabeul' && trip.line == 'nabeul') isCompatible = true;
        if ((lineKey == 'no-annaba' || lineKey == 'no-ghardimaou') &&
            (trip.line == 'no-annaba' || trip.line == 'no-ghardimaou')) {
          isCompatible = true;
        }
        if ((lineKey == 'gl-gabes' || lineKey == 'gl-tozeur') &&
            (trip.line == 'gl-gabes' || trip.line == 'gl-tozeur')) {
          isCompatible = true;
        }
        
        if (isCompatible) {
          results.add({
            'dep': stopTime,
            'arr': trip.arrTime,
            'train': trip.trainNumber,
            'via': trip.via,
            'dest': trip.stops.keys.last,
            'direction': trip.direction,
          });
        }
      }
    }
    
    results.sort((a, b) => a['dep']!.compareTo(b['dep']!));
    return results;
  }

  static String? _findStopTimeIgnoreCase(Map<String, String> stops, String stationName) {
    final lowerName = stationName.toLowerCase().trim();
    for (final entry in stops.entries) {
      final key = entry.key.toLowerCase().trim();
      if (key == lowerName || 
          key.contains(lowerName) || 
          lowerName.contains(key) ||
          (key.replaceAll('é', 'e').replaceAll('è', 'e') == lowerName.replaceAll('é', 'e').replaceAll('è', 'e'))) {
        return entry.value;
      }
    }
    return null;
  }
}

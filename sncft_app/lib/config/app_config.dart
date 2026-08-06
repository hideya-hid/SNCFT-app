class AppConfig {
  // URL du serveur Node.js
  // Utiliser 'http://10.0.2.2:3000' pour l'émulateur Android
  // Utiliser 'http://localhost:3000' pour iOS ou Web
  // Utiliser l'IP réelle du serveur pour un device physique
  static const serverUrl = String.fromEnvironment(
    'SNCFT_SERVER_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  // Clé API pour le flux GPS (doit correspondre au backend)
  static const apiKey = String.fromEnvironment(
    'SNCFT_API_KEY',
    defaultValue: 'dev-sncft-key',
  );

  // ID utilisateur pour le mode offline (favoris locaux)
  static const offlineUserId = 1;

  // Temps de rafraîchissement des données (ms)
  static const refreshInterval = 2000;
}

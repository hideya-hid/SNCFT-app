#include <TinyGPSPlus.h>
#include <HardwareSerial.h>
#include <WiFi.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>

// ─── Configuration ──────────────────────────────────────────
#define DEBUG_RAW_NMEA false   // true = affiche les trames brutes (debug uniquement)

const char* WIFI_SSID     = "VOTRE_WIFI";
const char* WIFI_PASSWORD = "VOTRE_MOT_DE_PASSE";

// IMPORTANT : Remplacez par l'IP de votre serveur Node.js
const char* SERVER_URL    = "http://10.61.215.207:3000/api/position";
const char* API_KEY       = "dev-sncft-key";

// IMPORTANT : L'ID doit commencer par GL-, NO- ou BIZ- pour être visible dans l'app
const char* TRAIN_ID      = "GL-ESP32"; 

const unsigned long SEND_INTERVAL_MS   = 2000;  // envoi toutes les 2s
const unsigned long FIX_TIMEOUT_MS     = 15000; // alerte si pas de fix
const unsigned long WIFI_RETRY_MS      = 10000; // tentative reconnexion WiFi

TinyGPSPlus gps;
HardwareSerial gpsSerial(2); // UART2 : RX=16, TX=17

unsigned long lastSendTime   = 0;
unsigned long lastFixTime    = 0;
unsigned long lastWifiRetry  = 0;
bool hasEverHadFix           = false;

// ─── Setup ───────────────────────────────────────────────────
void setup() {
  Serial.begin(115200);
  gpsSerial.begin(9600, SERIAL_8N1, 16, 17);

  connectWiFi();

  Serial.println("Tracker GPS SNCFT (ESP32) démarré...");
  lastFixTime = millis();
}

// ─── Boucle principale ──────────────────────────────────────
void loop() {
  readGpsData();

  unsigned long now = millis();

  // Vérifie la perte de fix
  if (hasEverHadFix && (now - lastFixTime > FIX_TIMEOUT_MS)) {
    Serial.println("⚠ Aucune position GPS valide depuis " + String(FIX_TIMEOUT_MS / 1000) + "s");
  }

  // Reconnexion WiFi si besoin
  if (WiFi.status() != WL_CONNECTED && now - lastWifiRetry > WIFI_RETRY_MS) {
    lastWifiRetry = now;
    connectWiFi();
  }

  // Envoi de la position si valide
  if (gps.location.isValid() && (now - lastSendTime > SEND_INTERVAL_MS)) {
    lastSendTime = now;
    sendPosition();
  }
}

// ─── Lecture GPS ─────────────────────────────────────────────
void readGpsData() {
  while (gpsSerial.available() > 0) {
    char c = gpsSerial.read();
    if (DEBUG_RAW_NMEA) Serial.write(c);
    gps.encode(c);
  }

  if (gps.location.isUpdated() && gps.location.isValid()) {
    hasEverHadFix = true;
    lastFixTime = millis();

    Serial.printf("📍 GPS: %.6f, %.6f | Vitesse: %.1f km/h\n",
      gps.location.lat(), gps.location.lng(),
      gps.speed.isValid() ? gps.speed.kmph() : 0.0);
  }
}

// ─── Envoi HTTP vers le backend ──────────────────────────────
void sendPosition() {
  if (WiFi.status() != WL_CONNECTED) {
    Serial.println("❌ Envoi annulé : WiFi non connecté");
    return;
  }

  JsonDocument doc;
  doc["id_train"]      = TRAIN_ID;
  doc["latitude"]     = gps.location.lat();  // Corrigé: 'latitude' pour le backend
  doc["longitude"]    = gps.location.lng();  // Corrigé: 'longitude' pour le backend
  doc["vitesse"]      = gps.speed.isValid() ? gps.speed.kmph() : 0.0;
  doc["derniere_gare"] = "En transit";       // Optionnel: pour l'affichage UI
  doc["destination"]   = "Tozeur";           // Aide au filtrage 'Grandes Lignes'
  doc["ligne"]         = "Grandes Lignes";

  String payload;
  serializeJson(doc, payload);

  HTTPClient http;
  http.begin(SERVER_URL);
  http.addHeader("Content-Type", "application/json");
  http.addHeader("x-api-key", API_KEY);
  http.setTimeout(3000);

  int httpCode = http.POST(payload);
  
  if (httpCode == 200) {
    Serial.println("✅ Position envoyée avec succès");
  } else if (httpCode > 0) {
    Serial.printf("⚠ Serveur a répondu: %d\n", httpCode);
  } else {
    Serial.printf("❌ Échec HTTP: %s\n", http.errorToString(httpCode).c_str());
  }
  
  http.end();
}

// ─── Connexion WiFi ──────────────────────────────────────────
void connectWiFi() {
  Serial.print("Connexion WiFi à " + String(WIFI_SSID));
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);

  unsigned long start = millis();
  while (WiFi.status() != WL_CONNECTED && millis() - start < 10000) {
    delay(500);
    Serial.print(".");
  }

  if (WiFi.status() == WL_CONNECTED) {
    Serial.println("\n✅ Connecté ! IP: " + WiFi.localIP().toString());
  } else {
    Serial.println("\n❌ Échec de connexion WiFi");
  }
}

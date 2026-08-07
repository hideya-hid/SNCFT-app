#include <TinyGPSPlus.h>
#include <HardwareSerial.h>
#include <WiFi.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>

// â”€â”€â”€ Configuration â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
#define WIFI_SSID       "Votre_SSID"
#define WIFI_PASSWORD   "Votre_MotDePasse"
#define SERVER_URL      "http://10.0.2.2:3000"   // Changer pour l'IP reelle du serveur
#define API_KEY         "dev-sncft-key"           // Doit correspondre a TRAIN_API_KEY du backend

#define SEND_INTERVAL_MS    5000    // Envoi toutes les 5 secondes
#define WIFI_RETRY_MS       10000   // Tentative reconnexion WiFi
#define FIX_TIMEOUT_MS      10000   // Timeout sans fix GPS

// â”€â”€â”€ Globals â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
TinyGPSPlus gps;
HardwareSerial gpsSerial(1); // UART1 sur ESP32

unsigned long lastSendTime = 0;
unsigned long lastWifiRetry = 0;
unsigned long lastFixTime = 0;
String trainId = "ESP32-001";
String ligne = "Grandes Lignes";

// â”€â”€â”€ Setup â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
void setup() {
  Serial.begin(115200);
  delay(2000);
  Serial.println("\n--- SNCFT GPS Tracker ---");

  // Init GPS serial (9600 baud typique pour modules GPS)
  gpsSerial.begin(9600, SERIAL_8N1, 16, 17); // RX=GPIO16, TX=GPIO17

  connectWiFi();
}

// â”€â”€â”€ WiFi Connection â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
void connectWiFi() {
  Serial.print("Connecting to WiFi...");
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);

  unsigned long start = millis();
  while (WiFi.status() != WL_CONNECTED && millis() - start < 10000) {
    delay(500);
    Serial.print(".");
  }

  if (WiFi.status() == WL_CONNECTED) {
    Serial.println("\nConnecte ! IP: " + WiFi.localIP().toString());
  } else {
    Serial.println("\nEchec de connexion WiFi");
  }
}

// â”€â”€â”€ Send Position to Backend â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
void sendPosition(double lat, double lng, double speed) {
  HTTPClient http;
  http.begin(SERVER_URL "/api/position");
  http.addHeader("Content-Type", "application/json");
  http.addHeader("x-api-key", API_KEY);
  http.setTimeout(3000);

  JsonDocument doc;
  doc["id_train"] = trainId;
  doc["latitude"] = lat;
  doc["longitude"] = lng;
  doc["vitesse"] = speed;
  doc["derniere_gare"] = "";
  doc["destination"] = "";
  doc["ligne"] = ligne;
  doc["status"] = "En circulation";

  String payload;
  serializeJson(doc, payload);

  int httpCode = http.POST(payload);

  if (httpCode == 200) {
    Serial.println("Position envoyee avec succes");
  } else if (httpCode > 0) {
    Serial.printf("Serveur a repondu: %d\n", httpCode);
  } else {
    Serial.printf("Echec HTTP: %s\n", http.errorToString(httpCode).c_str());
  }

  http.end();
}

// â”€â”€â”€ Loop â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
void loop() {
  // Read GPS data
  while (gpsSerial.available() > 0) {
    gps.encode(gpsSerial.read());
  }

  unsigned long now = millis();

  // Reconnect WiFi if lost
  if (WiFi.status() != WL_CONNECTED && now - lastWifiRetry > WIFI_RETRY_MS) {
    lastWifiRetry = now;
    Serial.println("Reconnexion WiFi...");
    connectWiFi();
  }

  // Send position if we have a fix
  if (gps.location.isValid() && (now - lastFixTime > FIX_TIMEOUT_MS || gps.location.age() < FIX_TIMEOUT_MS)) {
    lastFixTime = now;
    double speed = gps.speed.isValid() ? gps.speed.kmph() : 0.0;

    if (now - lastSendTime > SEND_INTERVAL_MS) {
      lastSendTime = now;

      if (WiFi.status() == WL_CONNECTED) {
        sendPosition(
          gps.location.lat(),
          gps.location.lng(),
          speed
        );
      } else {
        Serial.println("WiFi non connecte, position non envoyee");
      }
    }
  }

  delay(100);
}
require('dotenv').config();
const axios = require('axios');

const API_URL = `http://localhost:${process.env.PORT || 3000}/api/position`;
const API_KEY = process.env.TRAIN_API_KEY || 'dev-sncft-key';

const TRAINS = [
  { id: 'GL-5/57', route: 'Tunis -> Tozeur', lat: 36.795, lon: 10.170, speed: 85, line: 'gl-tozeur', dest: 'Tozeur' },
  { id: 'NO-TM1', route: 'Tunis -> Annaba', lat: 36.806, lon: 10.181, speed: 70, line: 'no-annaba', dest: 'Annaba' },
  { id: 'BAN-102', route: 'Tunis -> Erriadh', lat: 36.732, lon: 10.225, speed: 45, line: 'banlieue', dest: 'Erriadh' }
];

async function sendPosition(train) {
  // Simuler un léger mouvement
  train.lat += (Math.random() - 0.5) * 0.001;
  train.lon += (Math.random() - 0.5) * 0.001;
  train.speed = 40 + Math.random() * 60;

  try {
    await axios.post(API_URL, {
      id_train: train.id,
      latitude: train.lat,
      longitude: train.lon,
      vitesse: train.speed,
      derniere_gare: 'Gare Centrale',
      destination: train.dest,
      ligne: train.line,
      status: 'En circulation'
    }, {
      headers: { 'x-api-key': API_KEY }
    });
    console.log(`[SIM] Envoyé position pour ${train.id}`);
  } catch (error) {
    console.error(`[SIM] Erreur pour ${train.id}: ${error.message}`);
  }
}

console.log('Démarrage du simulateur SNCFT...');
setInterval(() => {
  TRAINS.forEach(sendPosition);
}, 3000);

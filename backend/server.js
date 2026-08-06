require('dotenv').config();
const express = require('express');
const http = require('http');
const { Server } = require('socket.io');

const PORT = Number(process.env.PORT || 3000);
const TRAIN_API_KEY = process.env.TRAIN_API_KEY || 'dev-sncft-key';

const app = express();
app.use(express.json({ limit: '16kb' }));
app.use(express.static(__dirname));

const server = http.createServer(app);
const io = new Server(server, { cors: { origin: '*' } });
const latestPositions = new Map();

function readNumber(value) {
  if (typeof value === 'number') return value;
  if (typeof value === 'string' && value.trim() !== '') return Number(value);
  return NaN;
}

function normalizePosition(payload) {
  const latitude = readNumber(payload.latitude ?? payload.lat);
  const longitude = readNumber(payload.longitude ?? payload.lng ?? payload.lon);
  const speed = readNumber(payload.vitesse ?? 0);

  return {
    id_train: String(payload.id_train ?? payload.id ?? '').trim(),
    latitude,
    longitude,
    vitesse: Number.isFinite(speed) ? speed : 0,
    derniere_gare: String(payload.derniere_gare ?? ''),
    status: String(payload.status ?? ''),
    destination: String(payload.destination ?? ''),
    ligne: String(payload.ligne ?? ''),
    updated_at: new Date().toISOString(),
  };
}

function validatePosition(position) {
  if (!position.id_train) return 'id_train requis';
  if (!Number.isFinite(position.latitude) || position.latitude < -90 || position.latitude > 90) {
    return 'latitude invalide';
  }
  if (!Number.isFinite(position.longitude) || position.longitude < -180 || position.longitude > 180) {
    return 'longitude invalide';
  }
  return null;
}

// Middleware d'authentification pour le flux GPS
const authMiddleware = (req, res, next) => {
  const apiKey = req.get('x-api-key');
  if (!apiKey || apiKey !== TRAIN_API_KEY) {
    console.warn(`Tentative d'accès non autorisée de l'IP: ${req.ip}`);
    return res.status(401).json({ error: 'Accès non autorisé : Clé API manquante ou invalide' });
  }
  next();
};

app.post('/api/position', authMiddleware, (req, res) => {
  const position = normalizePosition(req.body);
  const validationError = validatePosition(position);
  if (validationError) {
    console.warn('Position rejetee:', validationError, req.body);
    return res.status(400).json({ error: validationError });
  }

  latestPositions.set(position.id_train, position);
  io.emit('position_train', position);
  console.log(
    `Position recue [${position.id_train}] ${position.latitude}, ${position.longitude}`,
  );
  return res.sendStatus(200);
});

io.on('connection', (socket) => {
  console.log(`Client connecte : ${socket.id}`);
  socket.emit('positions_snapshot', Array.from(latestPositions.values()));

  socket.on('disconnect', () => {
    console.log(`Client deconnecte : ${socket.id}`);
  });
});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Serveur SNCFT operationnel sur le port ${PORT}`);
});

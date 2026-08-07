require('dotenv').config();
const express = require('express');
const http = require('http');
const { Server } = require('socket.io');

const PORT = Number(process.env.PORT || 3000);
const TRAIN_API_KEY = process.env.TRAIN_API_KEY || 'dev-sncft-key';
const POSITION_TTL = Number(process.env.POSITION_TTL_MS || 10 * 60 * 1000); // 10 minutes

const app = express();
app.use(express.json({ limit: '16kb' }));
app.use(express.static(__dirname));

const server = http.createServer(app);
const io = new Server(server, { cors: { origin: '*' } });

// Store latest positions for each train
const latestPositions = new Map();

// Periodic cleanup of expired train positions
setInterval(() => {
  const now = Date.now();
  for (const [id_train, position] of latestPositions.entries()) {
    const updatedAtTime = new Date(position.updated_at).getTime();
    if (now - updatedAtTime > POSITION_TTL) {
      latestPositions.delete(id_train);
      console.log(`[CLEANUP] Position expirée supprimée pour le train : ${id_train}`);
    }
  }
}, 60 * 1000); // Check every minute


function readNumber(value) {
  if (typeof value === 'number') return value;
  if (typeof value === 'string' && value.trim() !== '') return Number(value);
  return NaN;
}

function normalizePosition(payload) {
  const latitude = readNumber(payload.latitude ?? payload.lat);
  const longitude = readNumber(payload.longitude ?? payload.lng ?? payload.lon);

  if (!Number.isFinite(latitude) || latitude < -90 || latitude > 90) {
    return { error: 'latitude invalide' };
  }
  if (!Number.isFinite(longitude) || longitude < -180 || longitude > 180) {
    return { error: 'longitude invalide' };
  }

  return {
    id_train: String(payload.id_train ?? payload.id ?? '').trim(),
    latitude,
    longitude,
    vitesse: readNumber(payload.vitesse ?? payload.speed ?? 0),
    derniere_gare: String(payload.derniere_gare ?? payload.last_station ?? ''),
    destination: String(payload.destination ?? payload.dest ?? ''),
    ligne: String(payload.ligne ?? payload.line ?? ''),
    status: String(payload.status ?? 'En circulation'),
    updated_at: new Date().toISOString(),
  };
}

function authenticateApiKey(req, res, next) {
  const apiKey = req.headers['x-api-key'];
  if (!apiKey || apiKey !== TRAIN_API_KEY) {
    console.warn(`[AUTH] Rejet: x-api-key manquant ou invalide (IP: ${req.ip})`);
    return res.status(401).json({ error: 'Accès non autorisé : Clé API manquante ou invalide' });
  }
  next();
}


app.post('/api/position', authenticateApiKey, (req, res) => {
  const result = normalizePosition(req.body);

  if (result.error) {
    console.warn(`[API] Payload invalide: ${result.error}`, req.body);
    return res.status(400).json({ error: result.error });
  }

  const position = result;
  latestPositions.set(position.id_train, position);

  console.log(`[API] Position reçue [${position.id_train}] ${position.latitude}, ${position.longitude}`);

  // Broadcast to all connected clients
  io.emit('position_train', position);

  res.sendStatus(200);
});

// Get current positions snapshot via HTTP (useful for health checks)
app.get('/api/positions', authenticateApiKey, (req, res) => {
  res.json(Array.from(latestPositions.values()));
});

// Health check
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', trains: latestPositions.size });
});

// ─── Socket.io ──────────────────────────────────────────────────────────────────

io.use((socket, next) => {
  const key = socket.handshake.headers['x-api-key'];
  if (key !== TRAIN_API_KEY) {
    console.warn(`[SOCKET] Connexion refusée : clé API invalide ou manquante pour le socket ${socket.id}`);
    return next(new Error('unauthorized'));
  }
  next();
});

io.on('connection', (socket) => {
  console.log(`Client connecté : ${socket.id}`);

  // Send current snapshot to late-connecting clients
  socket.emit('positions_snapshot', Array.from(latestPositions.values()));

  socket.on('disconnect', () => {
    console.log(`Client déconnecté : ${socket.id}`);
  });
});


server.listen(PORT, '0.0.0.0', () => {
  console.log(`Serveur SNCFT opérationnel sur le port ${PORT}`);
  console.log(`API Key: ${TRAIN_API_KEY}`);
});
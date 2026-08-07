import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as socket_io;
import '../config/app_config.dart';
import '../models/train.dart';

class LiveGpsService with ChangeNotifier {
  final String serverUrl;
  final Map<String, Train> _trains = {};
  socket_io.Socket? _socket;
  bool _isConnected = false;

  LiveGpsService({required this.serverUrl});

  Map<String, Train> get trains => _trains;
  bool get isConnected => _isConnected;

  void connect() {
    _socket = socket_io.io(
      serverUrl,
      socket_io.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .enableReconnection()
          .setExtraHeaders({'x-api-key': AppConfig.apiKey})
          .build(),
    );

    _socket!.onConnect((_) {
      _isConnected = true;
      debugPrint('Connecte au serveur GPS : $serverUrl');
      notifyListeners();
    });

    _socket!.onDisconnect((_) {
      _isConnected = false;
      debugPrint('Deconnecte du serveur GPS');
      notifyListeners();
    });

    _socket!.onConnectError((err) {
      debugPrint('Erreur de connexion Socket.io : $err');
    });

    // Listen for real-time position updates
    _socket!.on('position_train', _handlePositionPayload);

    // Listen for snapshot of all current positions (for late-connecting clients)
    _socket!.on('positions_snapshot', _handlePositionPayload);
  }

  void _handlePositionPayload(dynamic data) {
    try {
      final payloads = data is List ? data : [data];
      for (final payload in payloads) {
        final train = Train.fromJson(Map<String, dynamic>.from(payload));
        _trains[train.id] = train;
      }
      if (payloads.isNotEmpty) notifyListeners();
    } catch (e) {
      debugPrint('Erreur parsing position recue : $e');
    }
  }

  @override
  void dispose() {
    _socket?.dispose();
    super.dispose();
  }
}
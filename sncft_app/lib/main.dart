import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'services/live_gps_service.dart';
import 'providers/favorites_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LiveGpsService(serverUrl: AppConfig.serverUrl)
            ..connect(),
        ),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: const SNCFTApp(),
    ),
  );
}

class SNCFTApp extends StatelessWidget {
  const SNCFTApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SNCFT Suivi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF001F54),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF001F54),
          primary: const Color(0xFF001F54),
          secondary: const Color(0xFFF59E0B),
          surface: Colors.white,
        ),
        fontFamily: 'Inter',
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF001F54),
          elevation: 0,
        ),
      ),
      home: const _AppRoot(),
    );
  }
}

class _AppRoot extends StatefulWidget {
  const _AppRoot();

  @override
  State<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<_AppRoot> {
  @override
  void initState() {
    super.initState();
    // Initialize favorites with default ID 1 (offline single-user mode)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FavoritesProvider>().loadFavorites(AppConfig.offlineUserId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}

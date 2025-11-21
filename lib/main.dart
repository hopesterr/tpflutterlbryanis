import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/game_state.dart';
import 'pages/settings_page.dart';
import 'pages/game_page.dart';

void main() {
  runApp(const ClickerApp());
}

/// Application principale avec router et provider
class ClickerApp extends StatelessWidget {
  const ClickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameState(),
      child: MaterialApp(
        title: 'Clicker Game',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        initialRoute: '/settings',
        routes: {
          '/settings': (context) => const SettingsPage(),
          '/game': (context) => const GamePage(),
        },
      ),
    );
  }
}


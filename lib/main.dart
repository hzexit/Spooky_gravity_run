import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'game/gravity_game.dart';
import 'ui/main_menu.dart';
import 'ui/game_over_menu.dart';
import 'ui/stats_menu.dart';
import 'ui/shop_menu.dart';
import 'ui/hud.dart';
import 'ui/pause_menu.dart';
import 'ui/settings_menu.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ล็อกแนวตั้ง + โหมดเต็มจอ
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  final game = GravityGame();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: GameWidget<GravityGame>(
          game: game,
          initialActiveOverlays: const ['menu'],
          overlayBuilderMap: {
            'menu': (context, GravityGame g) => MainMenu(game: g),
            'gameOver': (context, GravityGame g) => GameOverMenu(game: g),
            'stats': (context, GravityGame g) => StatsMenu(game: g),
            'shop': (context, GravityGame g) => ShopMenu(game: g),
            'hud': (context, GravityGame g) => Hud(game: g),
            'pause': (context, GravityGame g) => PauseMenu(game: g),
            'settings': (context, GravityGame g) => SettingsMenu(game: g),
          },
        ),
      ),
    ),
  );
}
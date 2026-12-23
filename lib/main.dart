import 'package:deepverse_game/deepverse_game.dart';
import 'package:flutter/material.dart';

/// Shows the games your server switches on. Replace the URLs, token and
/// app key with your own.
void main() => runApp(const MaterialApp(home: HubPage()));

class HubPage extends StatelessWidget {
  const HubPage({super.key});

  GameHub get hub => GameHub(
    ludo: LudoHost(
      me: () => const GameUser(id: 1, name: 'Player'),
      backend: LudoHttpBackend(
        baseUrl: 'https://api.example.com/api/v1/games/ludo',
        socketUrl: (code) => Uri.parse('wss://api.example.com/ws/ludo/$code'),
        headers: () => {'Authorization': 'Bearer <user token>'},
      ),
      balance: () => 1000,
    ),
    // Your server calls the Game SaaS launch API with its app secret and
    // returns the reply here.
    // Greedy plays as the server's web game.
    greedyLaunch: () async => GameSession.fromLaunch({
      'session_token': '<session token from your server>',
      'launch_url': 'https://games.example.com/play/game-screen?token=<session token>',
    }),
  );

  @override
  Widget build(BuildContext context) {
    final games = hub.available;
    return Scaffold(
      appBar: AppBar(title: const Text('Games')),
      body: ListView(
        children: [
          for (final g in games)
            ListTile(title: Text(g.title), onTap: () => hub.open(context, g.id)),
        ],
      ),
    );
  }
}

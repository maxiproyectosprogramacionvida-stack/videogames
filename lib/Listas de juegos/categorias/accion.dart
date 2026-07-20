import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class AccionPage extends StatefulWidget {
  const AccionPage({super.key});

  @override
  State<AccionPage> createState() => _AccionPageState();
}

class _AccionPageState extends State<AccionPage> {
  List games = [];

  @override
  void initState() {
    super.initState();
    fetchGames();
  }

  Future<void> fetchGames() async {
    final url = Uri.parse(
      "https://api.rawg.io/api/games?key=10117eecc9084c9c9ef300f06605b9c9&genres=action",
    );

    final response = await http.get(url);
    final data = json.decode(response.body);

    setState(() {
      games = data["results"];
    });
  }

  /// 🎥 Obtener trailer
  Future<String?> getTrailer(int gameId) async {
    final url = Uri.parse(
      "https://api.rawg.io/api/games/$gameId/movies?key=10117eecc9084c9c9ef300f06605b9c9",
    );

    final response = await http.get(url);
    final data = json.decode(response.body);

    if (data["results"].isNotEmpty) {
      return data["results"][0]["data"]["480"];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: Stack(
        children: [
          /// 🌌 Fondo
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF020617)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// 🔵 Glow
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          /// 📦 Contenido
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 16),

                const Text(
                  "Juegos de Acción",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: ListView.builder(
                    itemCount: games.length,
                    itemBuilder: (context, index) {
                      final game = games[index];

                      return Card(
                        color: Colors.white.withOpacity(0.05),
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: Image.network(
                            game["background_image"] ?? "",
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                          title: Text(
                            game["name"],
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            "⭐ ${game["rating"]}",
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                            ),
                            onPressed: () async {
                              final trailer = await getTrailer(game["id"]);

                              if (trailer != null) {
                                final uri = Uri.parse(trailer);
                                await launchUrl(uri);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("No hay trailer disponible"),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:videogamesmarket/Listas%20de%20juegos/carrito/carrito.dart';
import 'package:videogamesmarket/Listas%20de%20juegos/categorias/accion.dart';
import 'package:videogamesmarket/Listas%20de%20juegos/categorias/aventuraPage.dart';
import 'package:videogamesmarket/Listas%20de%20juegos/categorias/deportes.dart';
import 'package:videogamesmarket/Listas%20de%20juegos/categorias/rpgPage.dart';
import 'package:videogamesmarket/perfil/miPerfil.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List games = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchGames();
  }

  Future<void> fetchGames() async {
    final url = Uri.parse(
      "https://api.rawg.io/api/games?key=10117eecc9084c9c9ef300f06605b9c9",
    );

    final response = await http.get(url);
    final data = jsonDecode(response.body);

    setState(() {
      games = data["results"];
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Videogames Market",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: "Montserrat",
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_2),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: ((context) => const Miperfil())),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Carrito()),
              );
            },
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔥 Banner
                  Container(
                    margin: const EdgeInsets.all(16),
                    height: 180,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: const SizedBox(
                            width: double.infinity,
                            height: double.infinity,
                            child: Image(
                              image: NetworkImage(
                                "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/227300/header.jpg",
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.black.withOpacity(0.35),
                          ),
                        ),
                        const Positioned(
                          left: 16,
                          bottom: 16,
                          child: Text(
                            "🔥 Oferta de Hoy",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// 🎮 DESTACADOS
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Destacados",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Montserrat",
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    height: 220,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.only(left: 16),
                      itemCount: games.length,
                      itemBuilder: (context, index) {
                        final game = games[index];

                        return _gameCard(
                          game["name"],
                          game["background_image"] ??
                              "https://via.placeholder.com/150",
                          "\$${(game["rating"] * 10).toStringAsFixed(0)}",
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// 🎯 Categorías
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Categorías",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Montserrat",
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    height: 50,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.only(left: 16),
                      children: [
                        _categoryChip("Acción", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AccionPage(),
                            ),
                          );
                        }),
                        _categoryChip("RPG", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Rpgpage(),
                            ),
                          );
                        }),
                        _categoryChip("Deportes", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DeportesPage(),
                            ),
                          );
                        }),
                        _categoryChip("Aventura", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Aventurapage(),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// 💰 Ofertas
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Ofertas",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Montserrat",
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Column(
                    children: [
                      _offerTile("Red Dead Redemption 2", "\$59.99", "\$19.99"),
                      _offerTile("The Witcher 3", "\$39.99", "\$9.99"),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  /// 🎮 CARD
  Widget _gameCard(String title, String image, String price) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 0, 98, 255),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: "Montserrat",
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              price,
              style: const TextStyle(
                color: Colors.greenAccent,
                fontFamily: "Poppins",
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🎮 CATEGORY CHIP
  Widget _categoryChip(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 0, 98, 255),
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontFamily: "Poppins", color: Colors.white),
        ),
      ),
    );
  }

  /// 💰 OFERTAS
  Widget _offerTile(String title, String oldPrice, String newPrice) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 0, 98, 255),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_offer, color: Colors.greenAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: "Montserrat",
                color: Colors.white,
              ),
            ),
          ),
          Text(
            oldPrice,
            style: const TextStyle(
              decoration: TextDecoration.lineThrough,
              color: Colors.grey,
              fontFamily: "Poppins",
            ),
          ),
          const SizedBox(width: 8),
          Text(
            newPrice,
            style: const TextStyle(
              color: Colors.greenAccent,
              fontWeight: FontWeight.bold,
              fontFamily: "Poppins",
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../api/api_services.dart';
import '../api/game_models.dart';

class DetailPage extends StatefulWidget {
  final int gameId;
  const DetailPage({super.key, required this.gameId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final ApiService _apiService = ApiService();
  late Future<Map<String, dynamic>> _detailFuture;
  final Box<GameModel> _libraryBox = Hive.box<GameModel>('libraryBox');

  @override
  void initState() {
    super.initState();
    _detailFuture = _apiService.fetchGameDetail(widget.gameId);
  }

  @override
  Widget build(BuildContext context) {
    bool isOwned = _libraryBox.containsKey(widget.gameId);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Detail Game", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.blue));
          } else if (snapshot.hasError) {
            return Center(child: Text("Gagal memuat data", style: const TextStyle(color: Colors.red)));
          }

          final data = snapshot.data!;
          final gameModel = GameModel(
            id: data['id'],
            title: data['title'],
            thumbnail: data['thumbnail'],
            genre: data['genre'],
            platform: data['platform'],
          );

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'game-thumb-${data['id']}',
                  child: Image.network(data['thumbnail'], width: double.infinity, height: 220, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['title'], style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text("Genre: ${data['genre']} | Platform: ${data['platform']}", style: const TextStyle(color: Colors.blue, fontSize: 14)),
                      const SizedBox(height: 8),
                      Text("Rilis: ${data['release_date']} | Publisher: ${data['publisher']}", style: const TextStyle(color: Colors.grey)),
                      Text("Developer: ${data['developer']}", style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 16),
                      
                      // Tombol Dinamis Kondisional Get/Owned
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isOwned ? Colors.grey[800] : Colors.blue,
                          ),
                          onPressed: () {
                            setState(() {
                              if (isOwned) {
                                _libraryBox.delete(widget.gameId);
                              } else {
                                _libraryBox.put(widget.gameId, gameModel);
                              }
                            });
                          },
                          child: Text(
                            isOwned ? "✔ In Library" : "+ Get Game",
                            style: const TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text("Description:", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(data['description'], style: const TextStyle(color: Colors.white70, height: 1.4)),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
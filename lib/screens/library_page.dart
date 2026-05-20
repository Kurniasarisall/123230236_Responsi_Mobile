import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../api/game_models.dart';
import 'detail_page.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Box<GameModel> libraryBox = Hive.box<GameModel>('libraryBox');

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Library Anda", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: ValueListenableBuilder(
        valueListenable: libraryBox.listenable(),
        builder: (context, Box<GameModel> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text("Belum ada game yang dimiliki", style: TextStyle(color: Colors.white)));
          }

          final ownedGames = box.values.toList();
          return ListView.builder(
            itemCount: ownedGames.length,
            itemBuilder: (context, index) {
              final game = ownedGames[index];
              return ListTile(
                leading: Image.network(game.thumbnail, width: 70, fit: BoxFit.cover),
                title: Text(game.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text("${game.genre} • ${game.platform}", style: const TextStyle(color: Colors.grey)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => box.delete(game.id),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailPage(gameId: game.id)),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
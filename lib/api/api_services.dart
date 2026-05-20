import 'dart:convert';
import 'package:http/http.dart' as http;
import '../api/game_models.dart';

class ApiService {
  static const String baseUrl = "https://www.freetogame.com/api";

  // Ambil Daftar Semua Game
  Future<List<GameModel>> fetchAllGames() async {
    final response = await http.get(Uri.parse("$baseUrl/games"));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => GameModel.fromJson(json)).toList();
    } else {
      throw Exception("Gagal memuat daftar game");
    }
  }

  // Ambil Detail Spesifik Game
  Future<Map<String, dynamic>> fetchGameDetail(int gameId) async {
    final response = await http.get(Uri.parse("$baseUrl/game?id=$gameId"));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Gagal memuat detail game");
    }
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/random_user.dart';

class ApiRandomUser {
  final String url = 'https://randomuser.me/api/?results=100';

  Future<List<RandomUser>> getUsers() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;

      return results.map((json) => RandomUser.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar usuarios');
    }
  }
}

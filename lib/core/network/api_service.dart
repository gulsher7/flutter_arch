import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<dynamic>> fetchSimpsonsCharactersData() async {
    final response = await http.get(
      Uri.parse('https://thesimpsonsapi.com/api/characters'),
    );

    if (response.statusCode == 200) {
      
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load Simpsons characters data");
    }
  }
}

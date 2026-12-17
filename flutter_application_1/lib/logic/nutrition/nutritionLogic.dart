
import 'dart:convert';
import 'package:http/http.dart' as http;

class nutritioLogic {

  Future<void> fetchData() async {
    final url = Uri.parse(
      'https://recipeapi.io/api/v1/recipes?cuisine=italian&difficulty=easy&per_page=5',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      print(data['name']);
      print(data['description']);
    } else {
      print('API Error: ${response.statusCode}');
    }
  }

  Future<void> main() async {
    await fetchData();
  }

}


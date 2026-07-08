import 'dart:convert';

import 'package:commerce/services/MarkerItems.dart';
import 'package:http/http.dart' as http;
// import 'MarkerItems.dart';

class ApiService {

  Future<List<Markeritems>> fetchProducts() async {
  final apiUrl = Uri.parse('https://697cc7c1889a1aecfeb3960e.mockapi.io/Hotel/items');
  final response = await http.get(apiUrl);
  if(response.statusCode == 200) {
  final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
  return data.map((map)=>Markeritems.fromJson(map as Map<String,dynamic>)).toList();
    }else {
      throw Exception('Ошибка сети');
    }
  }
}
